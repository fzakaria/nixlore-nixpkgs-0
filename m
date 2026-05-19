From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtg-tools: fix runtime issues
Date: Tue, 19 May 2026 09:31:09 +0000
Message-ID: <521884.patch.09e457603eca@nixpkgs.nixlore.dev>
In-Reply-To: <521884@nixpkgs.nixlore.dev>
References: <521884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521884/commits/09e457603eca4a3450f92a89cd7e60dffe14b971
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Github runner, cat is no available in PATH.
Also, rtg-tools require a default configuration file
but the current version in nixpkgs was not writing
it.
---
 pkgs/by-name/rt/rtg-tools/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
index 226cdc1d4bd7..8cf9eee5e190 100644
--- a/pkgs/by-name/rt/rtg-tools/package.nix
+++ b/pkgs/by-name/rt/rtg-tools/package.nix
@@ -52,9 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail awk ${lib.getExe gawk} \
       --replace-fail "hostname -s" "${lib.getExe hostname} -s" \
       --replace-fail dirname ${lib.getExe' coreutils "dirname"} \
-      --replace-fail readlink ${lib.getExe' coreutils "readlink"}
+      --replace-fail readlink ${lib.getExe' coreutils "readlink"} \
+      --replace-fail cat ${lib.getExe' coreutils "cat"}
 
-    sed -i '/USER_JAVA_OPTS=$RTG_JAVA_OPTS/a mkdir -p $HOME/.config/rtg-tools'  installer/rtg
+    sed -i '/# Now write the selection to local config/i mkdir -p $HOME/.config/rtg-tools' installer/rtg
   '';
 
   checkPhase = ''
