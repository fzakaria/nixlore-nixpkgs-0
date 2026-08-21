From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zellijPlugins.jbz: fix build on darwin
Date: Fri, 21 Aug 2026 19:26:39 +0000
Message-ID: <555173.patch.ea94b8307675@nixpkgs.nixlore.dev>
In-Reply-To: <555173@nixpkgs.nixlore.dev>
References: <555173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555173/commits/ea94b83076750e74aabf245dcdeac02a87940e3e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/jbz.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
index f46df69e428e..829c64f20493 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/jbz.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   rustPlatform,
   pkgsBuildBuild,
+  libiconv,
+  stdenv,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jbz";
@@ -17,6 +19,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-U+P2LlhmXwaZy2a2eigrg545HTuV1T01jZfUOEUQ5+w=";
 
+  depsBuildBuild = lib.optionals stdenv.buildPlatform.isDarwin [
+    pkgsBuildBuild.stdenv.cc
+    libiconv
+  ];
+
   passthru.runtimeDeps = with pkgsBuildBuild; [
     bacon
     just
