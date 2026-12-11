From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mergerfs-tools: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:44:46 +0000
Message-ID: <600711.patch.a7e5c102e933@nixpkgs.nixlore.dev>
In-Reply-To: <600711@nixpkgs.nixlore.dev>
References: <600711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600711/commits/a7e5c102e933b1b7a9c38bf0ba12a794ec6b7fa1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mergerfs-tools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/me/mergerfs-tools/package.nix b/pkgs/by-name/me/mergerfs-tools/package.nix
index a466c79f6264..7abe74238e70 100644
--- a/pkgs/by-name/me/mergerfs-tools/package.nix
+++ b/pkgs/by-name/me/mergerfs-tools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   coreutils,
   makeWrapper,
   rsync,
@@ -19,8 +20,14 @@ stdenv.mkDerivation {
     hash = "sha256-9sn2ziIjes2squSGbjjXVch2zDFjQruWB4282p4jWcY=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ python3 ];
+  buildInputs = [
+    bashNonInteractive # Shebang of mergerfs.mktrash
+    python3
+  ];
 
   makeFlags = [
     "INSTALL=${coreutils}/bin/install"
