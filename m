From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: disable verbose logs for ninja install
Date: Mon, 20 Jul 2026 18:55:52 +0000
Message-ID: <543946.patch.f81dc01baccf@nixpkgs.nixlore.dev>
In-Reply-To: <543946@nixpkgs.nixlore.dev>
References: <543946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543946/commits/f81dc01baccffd06f97052900c8ed411ee94f6f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds get killed in Hydra because of excessive logging:
https://hydra.nixos.org/build/338201313

(cherry picked from commit 806ecb2655e5a38ce17b786e0a8c8f233637dd36)
---
 pkgs/development/rocm-modules/aotriton/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/aotriton/default.nix b/pkgs/development/rocm-modules/aotriton/default.nix
index 3f10e65a839f..3db4fc2021d6 100644
--- a/pkgs/development/rocm-modules/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/aotriton/default.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
   # This builds+installs
   installPhase = ''
     runHook preInstall
-    ninja -v install
+    ninja install
     runHook postInstall
   '';
   # tests are intended to be ran manually as test/ python scripts and need accelerator
