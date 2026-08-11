From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: expose driver libraries to NVENC probe
Date: Tue, 11 Aug 2026 20:05:14 +0000
Message-ID: <551599.patch.550e558bb712@nixpkgs.nixlore.dev>
In-Reply-To: <551599@nixpkgs.nixlore.dev>
References: <551599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551599/commits/550e558bb71274203bf2aef46cc1720feb24c13b
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The obs-nvenc-test subprocess dlopens libnvidia-encode.so.1. Ensure it inherits the NixOS graphics driver path from the OBS wrapper on Linux.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/applications/video/obs-studio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index ecb10ba4ca64..167f3ed949cb 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -217,7 +217,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       qtWrapperArgs+=(
-        --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
+        --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}${lib.optionalString stdenv.hostPlatform.isLinux ":/run/opengl-driver/lib"}"
         ''${gappsWrapperArgs[@]}
       )
     ''
