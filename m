From: "Basile Dura" <basile@bdura.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] microcad: add pkg-config back to linux native build inputs
Date: Sat, 12 Sep 2026 07:06:11 +0000
Message-ID: <562497.patch.02067d2119da@nixpkgs.nixlore.dev>
In-Reply-To: <562497@nixpkgs.nixlore.dev>
References: <562497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562497/commits/02067d2119da65ff5a7963a90925c05448bf25bb
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/microcad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mi/microcad/package.nix b/pkgs/by-name/mi/microcad/package.nix
index 7b711b653b0e..beb30853c157 100644
--- a/pkgs/by-name/mi/microcad/package.nix
+++ b/pkgs/by-name/mi/microcad/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromCodeberg,
   rustPlatform,
+  pkg-config,
   wayland,
   nix-update-script,
 }:
@@ -20,6 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-arPCdWRdPju5AfxH8u1td8V7hrzWSCfIDnJ2JsCW00w=";
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ wayland ];
   cargoBuildFlags = [
     "-p"
