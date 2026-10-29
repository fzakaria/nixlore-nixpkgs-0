From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harmonia: use system zstd and sqlite
Date: Thu, 29 Oct 2026 16:34:09 +0000
Message-ID: <580583.patch.1079f9590b62@nixpkgs.nixlore.dev>
In-Reply-To: <580583@nixpkgs.nixlore.dev>
References: <580583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580583/commits/1079f9590b62009dc86f6458c202c365ae8e859c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harmonia/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ha/harmonia/package.nix b/pkgs/by-name/ha/harmonia/package.nix
index 3a47b0f8c98c..491fb2e9ed11 100644
--- a/pkgs/by-name/ha/harmonia/package.nix
+++ b/pkgs/by-name/ha/harmonia/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   openssl,
+  zstd,
+  sqlite,
   pkg-config,
   rustPlatform,
   nix-update-script,
@@ -28,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     openssl
+    zstd
+    sqlite
   ];
 
   passthru = {
