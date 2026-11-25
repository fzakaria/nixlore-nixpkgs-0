From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFishPlugin: enable structuredAttrs and strictDeps by default
Date: Wed, 25 Nov 2026 14:55:56 +0000
Message-ID: <593115.patch.08737f901395@nixpkgs.nixlore.dev>
In-Reply-To: <593115@nixpkgs.nixlore.dev>
References: <593115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593115/commits/08737f901395cdba973bc80233f17ad403dd7bc4
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/build-fish-plugin.nix | 5 +++++
 pkgs/shells/fish/plugins/forgit.nix            | 5 +++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/shells/fish/plugins/build-fish-plugin.nix b/pkgs/shells/fish/plugins/build-fish-plugin.nix
index 350f7f41cd17..1d9fc219b701 100644
--- a/pkgs/shells/fish/plugins/build-fish-plugin.nix
+++ b/pkgs/shells/fish/plugins/build-fish-plugin.nix
@@ -28,6 +28,9 @@ lib.extendMkDerivation {
       checkPhase ? "",
       doCheck ? checkPhase != "",
 
+      strictDeps ? true,
+      __structuredAttrs ? true,
+
       ...
     }:
     {
@@ -72,5 +75,7 @@ lib.extendMkDerivation {
       checkPhase = ''
         fish "${writeScript "${finalAttrs.name}-test" checkPhase}"
       '';
+
+      inherit strictDeps __structuredAttrs;
     };
 }
diff --git a/pkgs/shells/fish/plugins/forgit.nix b/pkgs/shells/fish/plugins/forgit.nix
index 892ddec9cf30..f57b410846d7 100644
--- a/pkgs/shells/fish/plugins/forgit.nix
+++ b/pkgs/shells/fish/plugins/forgit.nix
@@ -2,6 +2,7 @@
   lib,
   buildFishPlugin,
   fetchFromGitHub,
+  bashNonInteractive,
 }:
 buildFishPlugin (finalAttrs: {
   pname = "forgit";
@@ -14,6 +15,10 @@ buildFishPlugin (finalAttrs: {
     hash = "sha256-XjGNq7ezjX6xPTS0p/1b0An9fFGn3Xm+4ojuq2EZf1I=";
   };
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   postInstall = ''
     cp -r bin $out/share/fish/vendor_conf.d/
   '';
