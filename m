From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nbted: add version test
Date: Tue, 08 Dec 2026 17:23:50 +0000
Message-ID: <599498.patch.2993ca355ff3@nixpkgs.nixlore.dev>
In-Reply-To: <599498@nixpkgs.nixlore.dev>
References: <599498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599498/commits/2993ca355ff3d2c2a761eaba58dd658b59168401
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbted/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbted/package.nix b/pkgs/by-name/nb/nbted/package.nix
index 74e75f2c7f75..54450c449e2e 100644
--- a/pkgs/by-name/nb/nbted/package.nix
+++ b/pkgs/by-name/nb/nbted/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libgit2,
+  testers,
   nix-update-script,
 }:
 
@@ -26,7 +27,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.VERGEN_GIT_SHA = finalAttrs.src.rev;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      version = ''
+        ${finalAttrs.meta.mainProgram} ${finalAttrs.version} ${finalAttrs.src.rev}
+        ${finalAttrs.meta.homepage}
+      '';
+    };
+  };
 
   meta = {
     description = "Command-line NBT editor";
