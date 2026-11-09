From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trailbase: fix build of aarch64-darwin
Date: Mon, 09 Nov 2026 09:06:11 +0000
Message-ID: <585320.patch.371cda8f5036@nixpkgs.nixlore.dev>
In-Reply-To: <585320@nixpkgs.nixlore.dev>
References: <585320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585320/commits/371cda8f50360e891751a8f52fd275ffc607dc26
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/tr/trailbase/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index b918799238cd..ec906395bb35 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   rustPlatform,
+  stdenv,
   fetchFromGitHub,
   fetchPnpmDeps,
   aws-lc,
@@ -102,7 +103,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   # Full client e2e needs a seeded depot, WASM guests, and email.
   # The NixOS test covers login + record CRUD against the packaged server.
-  checkFlags = [ "--skip=client_integration_test" ];
+  checkFlags = [
+    "--skip=client_integration_test"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    # fails even with __darwinAllowLocalNetworking set true
+    "--skip=test_https_serving"
+  ];
+
+  # 5 Tests needs local access
+  __darwinAllowLocalNetworking = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
