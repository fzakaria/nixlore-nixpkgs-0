From: "0k4r1m" <318737393+0k4r1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rmw: 0.9.5 -> 0.10.0
Date: Wed, 19 Aug 2026 20:58:18 +0000
Message-ID: <554468.patch.b9a2d0b78306@nixpkgs.nixlore.dev>
In-Reply-To: <554468@nixpkgs.nixlore.dev>
References: <554468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554468/commits/b9a2d0b783068266a3d9ba6ede1a791b06033819
X-GitHub-Login: 0k4r1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmw/package.nix | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/rm/rmw/package.nix b/pkgs/by-name/rm/rmw/package.nix
index 157049da2044..bfce0d40ee10 100644
--- a/pkgs/by-name/rm/rmw/package.nix
+++ b/pkgs/by-name/rm/rmw/package.nix
@@ -8,17 +8,22 @@
   canfigger,
   ncurses,
   gettext,
+  glib,
+  linuxHeaders,
 }:
 
+let
+  version = "0.10.0";
+in
 stdenv.mkDerivation (finalAttrs: {
+  inherit version;
   pname = "rmw";
-  version = "0.9.5";
 
   src = fetchFromGitHub {
     owner = "theimpossibleastronaut";
     repo = "rmw";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-JWNLSilZjmcAKfNe4ydVjYkcxKxf6Wby0GTV7lvFnW4=";
+    tag = "v${version}";
+    hash = "sha256-NT6P0/pPYyAlno+w0DZoZUepm8cbwlc3+Ety15CKV+g=";
     fetchSubmodules = true;
   };
 
@@ -26,20 +31,24 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     meson
     ninja
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux linuxHeaders;
 
   buildInputs = [
     canfigger
     ncurses
+    glib
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
 
   meta = {
-    description = "Trashcan/ recycle bin utility for the command line";
+    description = "trashcan/recycle bin utility for the command line";
     homepage = "https://github.com/theimpossibleastronaut/rmw";
-    changelog = "https://github.com/theimpossibleastronaut/rmw/blob/${finalAttrs.src.rev}/ChangeLog";
+    changelog = "https://github.com/theimpossibleastronaut/rmw/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      _0k4r1m
+    ];
     mainProgram = "rmw";
   };
 })
