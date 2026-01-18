From: "Arian van Putten" <arian@arianvp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] spire: add nixos tests to passthru
Date: Sun, 18 Jan 2026 22:25:47 +0000
Message-ID: <481447.patch.be8c4c2a60ab@nixpkgs.nixlore.dev>
In-Reply-To: <481447@nixpkgs.nixlore.dev>
References: <481447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481447/commits/be8c4c2a60ab4741671aa427fa24d27d26a44b79
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spire/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
index c2566041e239..2f0770f2a841 100644
--- a/pkgs/by-name/sp/spire/package.nix
+++ b/pkgs/by-name/sp/spire/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
   openssl,
 }:
 
@@ -85,6 +86,10 @@ buildGoModule (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) spire;
+  };
+
   meta = {
     description = "SPIFFE Runtime Environment";
     homepage = "https://spiffe.io/";
