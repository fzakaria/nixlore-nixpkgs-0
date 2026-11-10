From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustls-ffi: fix build
Date: Tue, 10 Nov 2026 08:42:33 +0000
Message-ID: <586001.patch.e6ce2a4a1b19@nixpkgs.nixlore.dev>
In-Reply-To: <586001@nixpkgs.nixlore.dev>
References: <586001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586001/commits/e6ce2a4a1b195cbccc9fb5f451ae0570f811e1e7
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347
Relates to #570938 , following #537108 .
---
 pkgs/by-name/ru/rustls-ffi/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ru/rustls-ffi/package.nix b/pkgs/by-name/ru/rustls-ffi/package.nix
index 8e66b3cf48b9..6aca1ffc5085 100644
--- a/pkgs/by-name/ru/rustls-ffi/package.nix
+++ b/pkgs/by-name/ru/rustls-ffi/package.nix
@@ -7,6 +7,7 @@
   cargo-c,
   validatePkgConfig,
   buildPackages,
+  aws-lc,
   libiconv,
   curl,
   apacheHttpd,
@@ -29,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-kzAvxC1YAlzXJD0ku99ASJ7wbBJ3dI/d8h7VIT+vBSo=";
   };
 
+  buildInputs = [
+    aws-lc
+  ];
+
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
   ];
