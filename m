From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/25] l-smash: migrate to finalAttrs
Date: Tue, 20 Oct 2026 11:52:11 +0000
Message-ID: <576368.patch.f000e287395c@nixpkgs.nixlore.dev>
In-Reply-To: <576368@nixpkgs.nixlore.dev>
References: <576368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576368/commits/f000e287395cfec9ea7a9a13140c709967319189
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/development/libraries/l-smash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/l-smash/default.nix b/pkgs/development/libraries/l-smash/default.nix
index 415c64f8b2c4..45fc5f43596c 100644
--- a/pkgs/development/libraries/l-smash/default.nix
+++ b/pkgs/development/libraries/l-smash/default.nix
@@ -5,14 +5,14 @@
   which,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "l-smash";
   version = "2.14.5";
 
   src = fetchFromGitHub {
     owner = "l-smash";
     repo = "l-smash";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-AiyCiKSjkrxvkpJqW2Ddjbb+1//zLKQaatPUeMRJmGU=";
   };
 
@@ -32,4 +32,4 @@ stdenv.mkDerivation rec {
     # The last successful Darwin Hydra build was in 2023
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
