From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] domination: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:33 +0000
Message-ID: <600691.patch.39220ff928e4@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/39220ff928e4b283636a851e310812c90f15b09a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/domination/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/do/domination/package.nix b/pkgs/by-name/do/domination/package.nix
index a9d7869eeb09..833c5e30077d 100644
--- a/pkgs/by-name/do/domination/package.nix
+++ b/pkgs/by-name/do/domination/package.nix
@@ -11,6 +11,7 @@
   makeDesktopItem,
   copyDesktopItems,
   nixosTests,
+  bashNonInteractive,
 }:
 
 let
@@ -44,6 +45,9 @@ stdenv.mkDerivation {
     hash = "sha256-CsZp8keaouNUngryhITd5nmy7GbpxiPW7aJR3WMBEw4=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     jdk8
     ant
@@ -52,6 +56,10 @@ stdenv.mkDerivation {
     copyDesktopItems
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebang of share/domination/mac.command
+  ];
+
   buildPhase = ''
     runHook preBuild
     cd swingUI
