From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chickenPackages.chickenEggs: Adapt update script
Date: Sun, 31 Aug 2025 21:01:01 +0000
Message-ID: <439007.patch.a536870a20cb@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007/commits/a536870a20cbf24a3743e5e769c4fb096abb8ecf
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use a new methods to update all eggs because git snapshots are no
longer provided by upstream.
---
 pkgs/development/compilers/chicken/5/update.sh | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh
index 2dcceef456dd..edf698c6dff4 100755
--- a/pkgs/development/compilers/chicken/5/update.sh
+++ b/pkgs/development/compilers/chicken/5/update.sh
@@ -1,10 +1,9 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken
+#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken nix-prefetch-git jq
 
 setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
-cd $(nix-prefetch-url \
-     'https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=snapshot;h=master;sf=tgz' \
-     --name chicken-eggs-5-latest --unpack --print-path | tail -1)
+cd $(nix-prefetch-git --deepClone --quiet \
+       https://code.call-cc.org/eggs-5-latest | jq --raw-output .path)
 
 echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $_this_dir/deps.toml
 for i, item in */*/*.egg {
