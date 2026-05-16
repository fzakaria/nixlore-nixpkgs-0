From: "Alexis Praga" <alexis@praga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtg-tools: fix runtime error
Date: Sat, 16 May 2026 21:36:49 +0000
Message-ID: <521102.patch.6b6c085479c3@nixpkgs.nixlore.dev>
In-Reply-To: <521102@nixpkgs.nixlore.dev>
References: <521102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521102/commits/6b6c085479c3cd02fa6fc8a69c2d287b40449811
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a new testing machine, dirname is not available
in the PATH  during execution.
---
 pkgs/by-name/rt/rtg-tools/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rt/rtg-tools/package.nix b/pkgs/by-name/rt/rtg-tools/package.nix
index 572a115a1734..226cdc1d4bd7 100644
--- a/pkgs/by-name/rt/rtg-tools/package.nix
+++ b/pkgs/by-name/rt/rtg-tools/package.nix
@@ -50,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
        --replace-fail 'RTG_JAVA="java"' 'RTG_JAVA="${lib.getExe jdk}"' \
       --replace-fail uname ${lib.getExe' coreutils "uname"} \
       --replace-fail awk ${lib.getExe gawk} \
-      --replace-fail "hostname -s" "${lib.getExe hostname} -s"
+      --replace-fail "hostname -s" "${lib.getExe hostname} -s" \
+      --replace-fail dirname ${lib.getExe' coreutils "dirname"} \
+      --replace-fail readlink ${lib.getExe' coreutils "readlink"}
 
     sed -i '/USER_JAVA_OPTS=$RTG_JAVA_OPTS/a mkdir -p $HOME/.config/rtg-tools'  installer/rtg
   '';
