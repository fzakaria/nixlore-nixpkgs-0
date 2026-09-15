From: "Paul Scarrone" <paul@scarrone.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal: set __structuredAttrs on the compiler derivation
Date: Tue, 15 Sep 2026 01:09:31 +0000
Message-ID: <563401.patch.a3b351d58885@nixpkgs.nixlore.dev>
In-Reply-To: <563401@nixpkgs.nixlore.dev>
References: <563401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563401/commits/a3b351d588851c6cc657292770c56c0d36bb47ae
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-vet (NPV-166) refuses new package attributes whose derivation
does not set `__structuredAttrs = true`, which blocked the pending
crystal_1_20 init (#512881). The environment was already moved into
`env` for this in 2026-02, so the switch is one line in `generic` and
applies to every version the file defines.
---
 pkgs/development/compilers/crystal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 3c6d6f85fe69..1a276a9eed70 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -100,6 +100,7 @@ let
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "crystal";
+      __structuredAttrs = true;
       inherit buildFlags doCheck version;
 
       src = fetchFromGitHub {
