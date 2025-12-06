From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graalvm-ce: do not move the JDK `release` file to `share/`
Date: Sat, 06 Dec 2025 01:36:35 +0000
Message-ID: <468293.patch.d8959c385c53@nixpkgs.nixlore.dev>
In-Reply-To: <468293@nixpkgs.nixlore.dev>
References: <468293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468293/commits/d8959c385c53697fac2e77eef6322b370fa66c12
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/graalvm/community-edition/buildGraalvm.nix       | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index 5b4821bf63df..8f77f87dd32a 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -172,7 +172,8 @@ let
 
           mkdir -p $out/share
           # move files in $out like LICENSE.txt
-          find $out/ -maxdepth 1 -type f -exec mv {} $out/share \;
+          # NOTE: The `release` file must be located at $JAVA_HOME/release
+          find $out/ -maxdepth 1 -type f ! -name release -exec mv {} $out/share \;
           # symbolic link to $out/lib/svm/LICENSE_NATIVEIMAGE.txt
           rm -f $out/LICENSE_NATIVEIMAGE.txt
 
