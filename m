From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixseparatedebuginfod2: use system zstd
Date: Thu, 29 Oct 2026 16:25:09 +0000
Message-ID: <580579.patch.cf213e417b45@nixpkgs.nixlore.dev>
In-Reply-To: <580579@nixpkgs.nixlore.dev>
References: <580579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580579/commits/cf213e417b45ee3c5ee4d2459ea826f6cd4dbacd
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixseparatedebuginfod2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
index a53b7fcd87fa..256e8c65728e 100644
--- a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
+++ b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
@@ -13,6 +13,7 @@
   systemdLibs,
   util-linux,
   cacert,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libarchive
     openssl
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     systemdLibs
