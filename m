From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ockam: don't build xtask
Date: Mon, 11 Aug 2025 14:20:22 +0000
Message-ID: <432822.patch.676bfc97acc7@nixpkgs.nixlore.dev>
In-Reply-To: <432822@nixpkgs.nixlore.dev>
References: <432822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432822/commits/676bfc97acc7e782f5a810d248df345812f4f636
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ockam/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/oc/ockam/package.nix b/pkgs/by-name/oc/ockam/package.nix
index a3c42b9ddf93..adca52d1536a 100644
--- a/pkgs/by-name/oc/ockam/package.nix
+++ b/pkgs/by-name/oc/ockam/package.nix
@@ -38,6 +38,8 @@ rustPlatform.buildRustPackage {
   # too many tests fail for now
   doCheck = false;
 
+  cargoBuildFlags = [ "-p ockam" ];
+
   meta = with lib; {
     description = "Orchestrate end-to-end encryption, cryptographic identities, mutual authentication, and authorization policies between distributed applications – at massive scale";
     homepage = "https://github.com/build-trust/ockam";
