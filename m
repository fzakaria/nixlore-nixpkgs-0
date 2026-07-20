From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.aotriton: disable verbose logs for ninja install
Date: Mon, 20 Jul 2026 03:42:37 +0000
Message-ID: <543692.patch.806ecb2655e5@nixpkgs.nixlore.dev>
In-Reply-To: <543692@nixpkgs.nixlore.dev>
References: <543692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543692/commits/806ecb2655e5a38ce17b786e0a8c8f233637dd36
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds get killed in Hydra because of excessive logging:
https://hydra.nixos.org/build/338201313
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
