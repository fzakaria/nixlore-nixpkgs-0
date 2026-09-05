From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastcrw: 0.32.0 -> 0.33.0
Date: Sat, 05 Sep 2026 08:32:50 +0000
Message-ID: <560139.patch.e31f716b92e7@nixpkgs.nixlore.dev>
In-Reply-To: <560139@nixpkgs.nixlore.dev>
References: <560139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560139/commits/e31f716b92e77e69b6e45d4ef289d2c93f238af9
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastcrw/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastcrw/package.nix b/pkgs/by-name/fa/fastcrw/package.nix
index c66b201f0e0c..26d817deb129 100644
--- a/pkgs/by-name/fa/fastcrw/package.nix
+++ b/pkgs/by-name/fa/fastcrw/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fastcrw";
-  version = "0.32.0";
+  version = "0.33.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "us";
     repo = "crw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zk8xjKPPifNiHqx/B01ZG3r9xgoG1p1D1M7LhQoHD5Y=";
+    hash = "sha256-ltZoCLgIR7jBBsyggLwZspwqCNspH4+jqpadyQ2HS/0=";
   };
 
-  cargoHash = "sha256-yVh3B9Xl5yB9YWG0+lDOudnD1qi2VpAWBnItFZiRr3c=";
+  cargoHash = "sha256-G4N82svyVX9MXRHLH9nrPXVl6PQWxVwzr8eRKYwezic=";
 
   # aws-lc-sys drives its C build through cmake and generates its bindings.
   nativeBuildInputs = [
@@ -37,9 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoTestFlags = [ "--no-fail-fast" ];
 
   checkFlags = [
-    # Dials a blackhole address to assert the error is a connect-phase timeout;
+    # Dial a blackhole address to assert the error is a connect-phase timeout;
     # the sandbox has no route at all, so it fails fast as "network unreachable".
     "--skip=http_only::tests::connection_failure_catches_connect_timeout"
+    "--skip=http_only::tests::is_retriable_error_false_for_connect_timeout"
 
     # The SSRF guard resolves the destination before a request is accepted, so
     # in the sandbox these get "DNS resolution failed" instead of the response
