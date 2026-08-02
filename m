From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] calls: fix wrong appstream package being used
Date: Sun, 02 Aug 2026 13:17:48 +0000
Message-ID: <548412.patch.c0bb9be9bd8e@nixpkgs.nixlore.dev>
In-Reply-To: <548412@nixpkgs.nixlore.dev>
References: <548412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548412/commits/c0bb9be9bd8ef239c63a3e1ff92d670198f38652
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`appstreamcli` is provided by `appstream`, not `appstream-glib`.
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
