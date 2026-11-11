From: "ginkogruen" <jasper@wolter-koeln.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moon: use system aws-lc & zstd
Date: Wed, 11 Nov 2026 15:12:57 +0000
Message-ID: <586765.patch.489444cf22fc@nixpkgs.nixlore.dev>
In-Reply-To: <586765@nixpkgs.nixlore.dev>
References: <586765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586765/commits/489444cf22fc32e921fa9226015a0f37f0ecb5b5
X-GitHub-Login: ginkogruen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index 1579ada009f0..f21aaae0651d 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   fetchFromGitHub,
   openssl,
+  aws-lc,
+  zstd,
   pkg-config,
   protobuf,
   versionCheckHook,
@@ -31,7 +33,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     OPENSSL_NO_VENDOR = 1;
   };
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+    zstd
+  ];
   nativeBuildInputs = [
     pkg-config
     protobuf
