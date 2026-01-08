From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m32edit.deps.buildCommand: fix the eval
Date: Thu, 08 Jan 2026 09:51:04 +0000
Message-ID: <478016.patch.14b42ff8866a@nixpkgs.nixlore.dev>
In-Reply-To: <478016@nixpkgs.nixlore.dev>
References: <478016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478016/commits/14b42ff8866a3539404ca325b9ea56ce5f772389
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the eval fails as:

    $ nix eval --impure --expr 'with import ./. {}; m32edit.deps.buildCommand'
    error:
       … while evaluating the attribute 'deps.buildCommand'
         at pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while calling the 'toString' builtin
         at /home/slyfox/dev/git/nixpkgs-master/pkgs/build-support/vm/default.nix:951:20:
          950|       ''
          951|         for i in ${toString packagesLists}; do
             |                    ^
          952|           echo "adding $i..."

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'packagesList' missing
       at pkgs/applications/audio/midas/generic.nix:65:25:
           64|       inherit (distro) urlPrefix;
           65|       packagesLists = [ distro.packagesList ];
             |                         ^
           66|       packages = [
       Did you mean packagesLists?

After the change the eval succeeds as expected:

    $ nix eval --impure --expr 'with import ./. {}; m32edit.deps.buildCommand'
    "for i in /nix/store/2zznbnkcn08fy1hsfjrz2zyh2bsk5v56-Packages.xz /nix/store/nagl6k96w1pwdglf8dwhvv8kh9hqn7d9-Packages.xz; do\n  echo \"adding $i...\"\n  case $i in\n    *.xz | *.lzma)\n      xz -d < $i >> ./Packages\n      ;;\n    *.bz2)\n      bunzip2 < $i >> ./Packages\n      ;;\n    *.gz)\n      gzip -dc < $i >> ./Packages\n      ;;\n  esac\ndone\n\nperl -w /nix/store/jiv4hmh6ckp2kzsn2wy17ylmrwfkc7zi-deb-closure.pl \\\n  ./Packages https://snapshot.debian.org/archive/debian/20260105T082626Z libstdc++6 libcurl4 libfreetype6 libasound2 libx11-6 libxext6 > $out\nnixfmt $out\n"
---
 pkgs/applications/audio/midas/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/midas/generic.nix b/pkgs/applications/audio/midas/generic.nix
index f6da31796192..b21ab315a178 100644
--- a/pkgs/applications/audio/midas/generic.nix
+++ b/pkgs/applications/audio/midas/generic.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     vmTools.debClosureGenerator {
       name = "x32edit-dependencies";
       inherit (distro) urlPrefix;
-      packagesLists = [ distro.packagesList ];
+      packagesLists = [ distro.packagesLists ];
       packages = [
         "libstdc++6"
         "libcurl4"
