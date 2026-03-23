From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingme: 0.2.6 -> 0.2.7
Date: Mon, 23 Mar 2026 07:02:21 +0000
Message-ID: <502443.patch.e56ccc46ebda@nixpkgs.nixlore.dev>
In-Reply-To: <502443@nixpkgs.nixlore.dev>
References: <502443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502443/commits/e56ccc46ebda6e0c81bb3ff39e8f6f2596ffd99f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingme/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pi/pingme/package.nix b/pkgs/by-name/pi/pingme/package.nix
index 89f5ce23bc39..8462e9b3a8e3 100644
--- a/pkgs/by-name/pi/pingme/package.nix
+++ b/pkgs/by-name/pi/pingme/package.nix
@@ -2,28 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "pingme";
-  version = "0.2.6";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "kha7iq";
     repo = "pingme";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-i+EZ3HfuxHSuZDe0+nfZVvoNZN5XcdQFwfgOg4OLBOs=";
+    hash = "sha256-KqXnekhgWlebfkUzKfwqy3ouawfdTRb1M8QKN+TJNh8=";
   };
 
-  vendorHash = "sha256-fEJII8qSDIbMNhRfuYUsRA1AmOXR27iHpBPNCDFI4xQ=";
-
-  # bump go version
-  preBuild = ''
-    substituteInPlace go.mod \
-      --replace-fail 'go 1.16' 'go 1.21'
-    go mod tidy
-  '';
-  proxyVendor = true;
+  vendorHash = "sha256-NpSgVUbft2chKdRwE6n5kwhAZMmVVa6NCWkxWL3wCac=";
 
   ldflags = [
     "-s"
@@ -31,6 +24,10 @@ buildGoModule (finalAttrs: {
     "-X=main.Version=${finalAttrs.version}"
   ];
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     changelog = "https://github.com/kha7iq/pingme/releases/tag/${finalAttrs.src.rev}";
     description = "Send messages or alerts to multiple messaging platforms & email";
