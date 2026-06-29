From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] leetgpu: remove x86_64-darwin
Date: Mon, 29 Jun 2026 02:56:02 +0000
Message-ID: <536516.patch.91024213c322@nixpkgs.nixlore.dev>
In-Reply-To: <536516@nixpkgs.nixlore.dev>
References: <536516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536516/commits/91024213c322e6e4ba1701cda7aa0bac2695fd82
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/leetgpu/package.nix | 5 -----
 pkgs/by-name/le/leetgpu/update.sh   | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/le/leetgpu/package.nix b/pkgs/by-name/le/leetgpu/package.nix
index c1225e123892..78a13e1fffa3 100644
--- a/pkgs/by-name/le/leetgpu/package.nix
+++ b/pkgs/by-name/le/leetgpu/package.nix
@@ -26,11 +26,6 @@ let
       url = "https://cli.leetgpu.com/dist/${version}/leetgpu-macos-arm64";
       hash = "sha256-B1Sdyw+6fDBKS3PsINmiNA9PnOtEpDZiodFPsx+qk1Y=";
     };
-
-    x86_64-darwin = fetchurl {
-      url = "https://cli.leetgpu.com/dist/${version}/leetgpu-macos-amd64";
-      hash = "sha256-Iw2w0qDddM38OE37mVZ4krRTqjKGhXPxZSCav+oM1ac=";
-    };
   };
 
   src = srcs.${stdenvNoCC.hostPlatform.system} or throwSystem;
diff --git a/pkgs/by-name/le/leetgpu/update.sh b/pkgs/by-name/le/leetgpu/update.sh
index 6a1f26c5d462..b30ac924cbe9 100755
--- a/pkgs/by-name/le/leetgpu/update.sh
+++ b/pkgs/by-name/le/leetgpu/update.sh
@@ -16,7 +16,6 @@ update-source-version leetgpu $latestVersion || true
 for system in \
     x86_64-linux \
     aarch64-linux \
-    x86_64-darwin \
     aarch64-darwin; do
     hash=$(nix store prefetch-file --json --hash-type sha256 \
       $(nix-instantiate --eval --raw -E "with import ./. {}; leetgpu.src.url" --system "$system") | jq -r '.hash')
