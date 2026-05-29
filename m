From: "nelind" <nel.n.lindberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] tranquil-pds: add nixos test to passthru
Date: Fri, 29 May 2026 17:37:20 +0000
Message-ID: <525658.patch.0b8e37fa0f40@nixpkgs.nixlore.dev>
In-Reply-To: <525658@nixpkgs.nixlore.dev>
References: <525658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525658/commits/0b8e37fa0f402d5f3abfacf250b64a774346104b
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tranquil-pds/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
index 8832b2768c8c..9d274810bc64 100644
--- a/pkgs/by-name/tr/tranquil-pds/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   protobuf,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # disable the check phase for now
   doCheck = false;
 
+  passthru.tests = { inherit (nixosTests) tranquil-pds; };
+
   meta = {
     description = "Tranquil ATProto Personal Data Server implementation written in Rust";
     homepage = "https://tangled.org/tranquil.farm/tranquil-pds";
