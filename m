From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qttools: Crash notification after user login
Date: Sat, 06 Jun 2026 13:32:40 +0000
Message-ID: <517705.c4638919415@nixpkgs.nixlore.dev>
In-Reply-To: <517705@nixpkgs.nixlore.dev>
References: <517705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517705#issuecomment-4638919415
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is interested in a temporary solution, here is an overlay for patching the `qtbase` package in `v6.11.0`.

It applies the patch that can be obtained from [QDBusMetaObject: ensure custom types are normalized](https://codereview.qt-project.org/c/qt/qtbase/+/726211/1) under _Download_, the file `5bc70ef.diff` in the bottom left of the dialog box.

Be aware that since many other QT packages depend on it, this will result in a very long rebuild process.
```SH
final: prev:
let
  patchedQtbase = prev.qt6.qtbase.overrideAttrs (
    oldAttrs:
    if oldAttrs.version == "6.11.0" then
      {
        patches = (oldAttrs.patches or [ ]) ++ [
          # https://codereview.qt-project.org/c/qt/qtbase/+/726211/1
          (prev.fetchpatch {
            name = "qtbase-gerrit-726211.patch";
            url = "https://codereview.qt-project.org/changes/qt%2Fqtbase~726211/revisions/1/patch?download&raw";
            hash = "sha256-xRYPWuFZGf7JZmYBiGoSaN/3v3c7+GxtHIYFtaekP70=";
          })
        ];
      }
    else
      oldAttrs
  );

  overrideQtScope =
    scope:
    let
      patchedScope = scope.overrideScope (
        qfinal: qprev: {
          qtbase = patchedQtbase;
        }
      );
    in
    # preserve original .override functions
    # required by python-packages.nix and other deep framework evaluators
    patchedScope // (if scope ? override then { inherit (scope) override; } else { });
in
{
  qt6 = overrideQtScope prev.qt6;
  qt6Packages = overrideQtScope prev.qt6Packages;
}
```
---

Patch for `/src/dbus/qdbusmetaobject.cpp`:

8b54513.diff
```diff
From 8b54513cdcf62047376a5d27d784ad68a8f235bf Mon Sep 17 00:00:00 2001
From: Thiago Macieira <thiago.macieira@intel.com>
Date: Mon, 30 Mar 2026 11:47:58 -0400
Subject: [PATCH] QDBusMetaObject: ensure custom types are normalized

The QMetaTypeInterface::name field has been expected to be normalized
since commit 4dbac23e5354638224d8d99ba3342067c015a04b from 6.0. This
code from 5.2 didn't do that, despite having been updated for 6.0. We
just never noticed because QMetaType was lenient.

That changed in commit cfcf10e0911ec778c1de112fcbbd34cea4612598
("QMetaType: Optimize unregistering of custom types") from 6.11, which
changed the unregistration code to rely on that assumption. That caused
the search for a metatype in unregisterDynamicType() to fail to find
anything and thus crash when dereferencing the end:

        auto it = aliases.find(ti->name);
        if (it->data() == ti) {

[ChangeLog][Tools][qdbus] Fixed a bug that would cause the tool to crash
on exit when querying remote objects containing complex arguments.

Fixes: QTBUG-145359
Change-Id: Ia2f22f953e28a100b0d0fffdfae6f2a6d28ac5f8
Reviewed-by: Joerg Bornemann <joerg.bornemann@qt.io>
Reviewed-by: Ulf Hermann <ulf.hermann@qt.io>
(cherry picked from commit c4182bd5e791c6e209c5084c33e4f6a105722d5f)
Reviewed-by: Qt Cherry-pick Bot <cherrypick_bot@qt-project.org>
---

diff --git a/src/dbus/qdbusmetaobject.cpp b/src/dbus/qdbusmetaobject.cpp
index 149392f..70b861e 100644
--- a/src/dbus/qdbusmetaobject.cpp
+++ b/src/dbus/qdbusmetaobject.cpp
@@ -173,6 +173,7 @@
             // type is still unknown or doesn't match back to the signature that it
             // was expected to, so synthesize a fake type
             typeName = "QDBusRawType<0x" + signature.toHex() + ">*";
+            Q_ASSERT(typeName == QMetaObject::normalizedType(typeName));
             type = registerComplexDBusType(typeName);
         }
 
@@ -195,6 +196,7 @@
             type = qMetaTypeId<QByteArrayList>();
         } else {
             result.name = "{D-Bus type \"" + signature + "\"}";
+            result.name = QMetaObject::normalizedType(result.name);
             type = registerComplexDBusType(result.name);
         }
     } else {
```
---

Also referenced in _Qt Bug Tracker_:
[qdbus command crashes on exit in QMetaType::unregisterMetaType](https://qt-project.atlassian.net/browse/QTBUG-145359?focusedCommentId=2623095)
