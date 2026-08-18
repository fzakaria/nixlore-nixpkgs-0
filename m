From: "abstracts33d" <abstract.s33d@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtdeclarative: backport QTBUG-147153 InternalClass crash fix
Date: Tue, 18 Aug 2026 08:35:06 +0000
Message-ID: <553839.patch.44da7d4f09c3@nixpkgs.nixlore.dev>
In-Reply-To: <553839@nixpkgs.nixlore.dev>
References: <553839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553839/commits/44da7d4f09c3dc5480e0b065ef92b850b47daf11
X-GitHub-Login: abstracts33d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QV4's InternalClass::changeMember returns a stale property index when
cleanInternalClass rebuilds the transition hierarchy, which happens
after 255 redundant transitions from add/delete/re-add property churn
on a JS object. The rebuilt object may hold all surviving members
inline with no out-of-line memberData, so a store through the stale
index dereferences null. Long-running QML applications crash with
SIGSEGV in QV4::Object::insertMember; reported against quickshell
based desktop shells (noctalia-dev/noctalia#3992) with a deterministic
reproducer.

Upstream fix qt/qtdeclarative@624e90bb5e (Pick-to: 6.12 6.11 6.8) is
not in any released Qt yet (absent from 6.11.1). Patch applies to
6.11.1 with offsets only.
---
 .../libraries/qt-6/modules/qtdeclarative/default.nix     | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
index cfcdb5f6c59a..113d717a5f6e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdeclarative/default.nix
@@ -57,6 +57,15 @@ qtModule {
       url = "https://github.com/qt/qtdeclarative/commit/9d4d376726a6ce15c429128dc65b927e411e40da.diff";
       hash = "sha256-XhfliF5wZuN4/E55f8hfipIRjxBe9V7vL1cgn5p4xqA=";
     })
+
+    # backport fix for a QV4 heap corruption crash on JS objects with
+    # add/delete/re-add property churn (QTBUG-147153); crashes e.g.
+    # quickshell-based shells like noctalia-shell
+    # https://bugreports.qt.io/browse/QTBUG-147153
+    (fetchpatch {
+      url = "https://github.com/qt/qtdeclarative/commit/624e90bb5e89837d4b759b43e2120b059d98a41e.diff";
+      hash = "sha256-7duTYpHZusVNDMlkm19dCppEWBejjTbc0sy3QvJG65s=";
+    })
   ];
 
   cmakeFlags = [
