From: "Alexander A. Klimov" <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bun: use the -baseline upstream build for older CPUs without AVX2
Date: Mon, 02 Nov 2026 14:41:48 +0000
Message-ID: <582258.patch.704d5ed6d61c@nixpkgs.nixlore.dev>
In-Reply-To: <582258@nixpkgs.nixlore.dev>
References: <582258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582258/commits/704d5ed6d61c7b023d6854874bc1f46914703a7c
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e439af0fbc7197adb2c600a537511828d5c6adb7)
---
 pkgs/by-name/bu/bun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 928ec621b10e..f60a0ce991c1 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -92,8 +92,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         hash = "sha256-qYumpIDyL9qbNDYmuQak4mqlNhi/hdK8WSjs8rpF8O0=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64.zip";
-        hash = "sha256-ecB3H6i5LDOq5B4VoODTB+qZ0OLwAxfHHGxTI3p44lo=";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64-baseline.zip";
+        hash = "sha256-nYokKSpwaAkCBdqsCloiP19pc29Sh+N7+I07QDHtx1A=";
       };
     };
     updateScript = writeShellScript "update-bun" ''
