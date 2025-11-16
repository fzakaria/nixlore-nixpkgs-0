From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-prefetch-scripts: add toastal as a co-maintainer
Date: Sun, 16 Nov 2025 08:23:14 +0000
Message-ID: <462164.patch.7e5bb170f70d@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164/commits/7e5bb170f70d3654d5b44d172e044c5a8d4428a5
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package-management/nix-prefetch-scripts/default.nix    | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index f01fec4e447e..45f9e792ef0e 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -41,7 +41,7 @@ let
         set -eu
         export PATH="${lib.makeBinPath deps}:$PATH"
         export HOME="/homeless-shelter"
-        exec ${src} "$@"
+        exec ${lib.getExe shell} ${src} "$@"
       '';
 
       checkPhase = /* sh */ ''
@@ -52,7 +52,10 @@ let
 
       meta = {
         description = "Script used to obtain source hashes for fetch${tool}";
-        maintainers = with lib.maintainers; [ bennofs ];
+        maintainers = with lib.maintainers; [
+          bennofs
+          toastal
+        ];
         platforms = lib.platforms.unix;
         mainProgram = "nix-prefetch-${tool}";
       };
