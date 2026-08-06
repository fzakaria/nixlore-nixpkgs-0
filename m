From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] calls: fix wrong appstream package being used
Date: Thu, 06 Aug 2026 13:31:10 +0000
Message-ID: <549878.patch.d9649552066d@nixpkgs.nixlore.dev>
In-Reply-To: <549878@nixpkgs.nixlore.dev>
References: <549878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549878/commits/d9649552066d19b1658bd22f6e53aa4b84f25df1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`appstreamcli` is provided by `appstream`, not `appstream-glib`.

(cherry picked from commit c0bb9be9bd8ef239c63a3e1ff92d670198f38652)
---
 pkgs/by-name/ca/calls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calls/package.nix b/pkgs/by-name/ca/calls/package.nix
index 5b2ba6c060d9..6b395f00c29a 100644
--- a/pkgs/by-name/ca/calls/package.nix
+++ b/pkgs/by-name/ca/calls/package.nix
@@ -17,7 +17,7 @@
   evolution-data-server-gtk4,
   folks,
   desktop-file-utils,
-  appstream-glib,
+  appstream,
   libpeas2,
   dbus,
   vala,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     desktop-file-utils
-    appstream-glib
+    appstream
     vala
     wrapGAppsHook4
     gtk-doc
