From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miniserve: use system zstd
Date: Fri, 30 Oct 2026 00:29:48 +0000
Message-ID: <580745.patch.ab7c6b95c83a@nixpkgs.nixlore.dev>
In-Reply-To: <580745@nixpkgs.nixlore.dev>
References: <580745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580745/commits/ab7c6b95c83a235cf5a313eebde4857a818babd5
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniserve/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/miniserve/package.nix b/pkgs/by-name/mi/miniserve/package.nix
index d84f8d0682cf..1cbe3d61e91e 100644
--- a/pkgs/by-name/mi/miniserve/package.nix
+++ b/pkgs/by-name/mi/miniserve/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   installShellFiles,
   openssl,
+  zstd,
   cacert,
   stdenv,
   curl,
@@ -34,7 +35,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
 
   nativeCheckInputs = [
     curl
