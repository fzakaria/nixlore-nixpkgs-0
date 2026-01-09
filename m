From: "Misaka13514" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hmcl: add xrandr to PATH for LWJGL 2 support
Date: Fri, 09 Jan 2026 06:55:12 +0000
Message-ID: <478312.patch.dd42d0480202@nixpkgs.nixlore.dev>
In-Reply-To: <478312@nixpkgs.nixlore.dev>
References: <478312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478312/commits/dd42d04802022ebb3ea9ab523000572c91961eb3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d66987ae5c94286ac36843819d5978dd6c45b73a)
---
 pkgs/by-name/hm/hmcl/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index 9df6e3918a47..e295cd7fa789 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -176,7 +176,9 @@ stdenv.mkDerivation (finalAttrs: {
     makeShellWrapper ${hmclJdk}/bin/java $out/bin/hmcl \
       --add-flags "-jar $out/lib/hmcl/hmcl-terracotta-patch.jar" \
       --set LD_LIBRARY_PATH ${lib.makeLibraryPath finalAttrs.runtimeDeps} \
-      --prefix PATH : "${lib.makeBinPath minecraftJdks}" \
+      --prefix PATH : "${
+        lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xorg.xrandr)
+      }" \
       --run 'cd $HOME' \
       ''${gappsWrapperArgs[@]}
   '';
