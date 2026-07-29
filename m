From: "Alexander A. Klimov" <a@kli.mov>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: use the -baseline upstream build for older CPUs without AVX2
Date: Wed, 29 Jul 2026 14:37:53 +0000
Message-ID: <547108.patch.e439af0fbc71@nixpkgs.nixlore.dev>
In-Reply-To: <547108@nixpkgs.nixlore.dev>
References: <547108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547108/commits/e439af0fbc7197adb2c600a537511828d5c6adb7
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bun/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bun/package.nix b/pkgs/by-name/bu/bun/package.nix
index 2ead9ba2e839..9a380cca1a54 100644
--- a/pkgs/by-name/bu/bun/package.nix
+++ b/pkgs/by-name/bu/bun/package.nix
@@ -76,8 +76,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         hash = "sha256-cLrkGzkIsKEg4eWMXIrzDnSvrjuNEbDT/djnh937SyI=";
       };
       "x86_64-linux" = fetchurl {
-        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64.zip";
-        hash = "sha256-ecB3H6i5LDOq5B4VoODTB+qZ0OLwAxfHHGxTI3p44lo=";
+        url = "https://github.com/oven-sh/bun/releases/download/bun-v${finalAttrs.version}/bun-linux-x64-baseline.zip";
+        hash = "sha256-nYokKSpwaAkCBdqsCloiP19pc29Sh+N7+I07QDHtx1A=";
       };
     };
     updateScript = writeShellScript "update-bun" ''
