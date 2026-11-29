From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tfupdate: fix build with Go 1.27
Date: Sun, 29 Nov 2026 09:44:37 +0000
Message-ID: <594964.patch.2bd644cb4690@nixpkgs.nixlore.dev>
In-Reply-To: <594964@nixpkgs.nixlore.dev>
References: <594964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594964/commits/2bd644cb4690d4f72098331cae63beed5ddeec22
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
(cherry picked from commit 46eb1820b64a30a88377e653f50f625140c0ff9c)
---
 pkgs/by-name/tf/tfupdate/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/tf/tfupdate/package.nix b/pkgs/by-name/tf/tfupdate/package.nix
index a3ff2bbe64fd..447fd60043cb 100644
--- a/pkgs/by-name/tf/tfupdate/package.nix
+++ b/pkgs/by-name/tf/tfupdate/package.nix
@@ -17,6 +17,20 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-5dz76K1/sBmms1iL7dFHXg2jJwsRmDlgstiHKExBAyU=";
 
+  # Go 1.27 changed DEFLATE output, breaking the hardcoded hashes of the generated ZIP fixtures.
+  # https://go.dev/doc/go1.27#compressflatepkgcompressflate
+  checkFlags =
+    let
+      skippedTests = [
+        "TestShaSumsDataToZhHash"
+        "TestProviderIndexGetOrCreateProviderVersion"
+        "TestBuildProviderVersionFromDownload"
+        "TestProviderLockClientProviderDownload"
+        "TestValidateSHA256Sum"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
+
   # Tests start http servers which need to bind to local addresses:
   # panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: bind: operation not permitted
   __darwinAllowLocalNetworking = true;
