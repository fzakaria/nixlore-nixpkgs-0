From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] protoc-gen-swift: include submodules for building with Swift 6
Date: Sun, 30 Aug 2026 03:43:23 +0000
Message-ID: <557896.patch.d0be72e769fd@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/d0be72e769fd09b610e9c059a595e09128607b93
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swift-protobuf uses a different `Package.swift` when building with
Swift 6. This one requires several submodules. These will be vendored in
later versions of swift-protobuf, but the one currently packages
requires them to be fetched.
---
 pkgs/by-name/pr/protoc-gen-swift/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
index 1c6b5dea7215..cecaf3f3844a 100644
--- a/pkgs/by-name/pr/protoc-gen-swift/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-swift/package.nix
@@ -17,7 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "swift-protobuf";
     rev = "${finalAttrs.version}";
-    hash = "sha256-DnnDT4egw00tvy84PuyvSKINjVwueg7QRSQrwD81qbg=";
+    hash = "sha256-Kit/kQDNs0ohtaNC0xWxG6o0vNGUWWE++YK1JP2o8OM=";
+    fetchSubmodules = true;
   };
 
   nativeBuildInputs = [
