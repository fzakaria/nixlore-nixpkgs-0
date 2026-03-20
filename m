From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aimp: fix treefmt formatting
Date: Fri, 20 Mar 2026 23:27:08 +0000
Message-ID: <501789.patch.2df50d00bdd9@nixpkgs.nixlore.dev>
In-Reply-To: <501789@nixpkgs.nixlore.dev>
References: <501789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501789/commits/2df50d00bdd99cf8456852aa046f706555b3401a
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/ai/aimp/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ai/aimp/package.nix b/pkgs/by-name/ai/aimp/package.nix
index 76e9b35f3809..1755aa0e7d93 100644
--- a/pkgs/by-name/ai/aimp/package.nix
+++ b/pkgs/by-name/ai/aimp/package.nix
@@ -114,9 +114,11 @@ stdenv.mkDerivation (finalAttrs: {
       makeWrapper $out/opt/aimp/$bin $out/bin/$lower \
         "''${gappsWrapperArgs[@]}" \
         --prefix LD_LIBRARY_PATH : "$out/opt/aimp" \
-        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [
-          libpulseaudio
-        ]}"
+        --prefix LD_LIBRARY_PATH : "${
+          lib.makeLibraryPath [
+            libpulseaudio
+          ]
+        }"
     done
 
     runHook postInstall
