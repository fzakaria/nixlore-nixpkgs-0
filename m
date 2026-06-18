From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.mypy-boto3-*: adjust update script
Date: Thu, 18 Jun 2026 08:20:08 +0000
Message-ID: <532922.patch.de1534b9d1e0@nixpkgs.nixlore.dev>
In-Reply-To: <532922@nixpkgs.nixlore.dev>
References: <532922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532922/commits/de1534b9d1e0792a334a99a2af19a614cbd60c3f
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/update.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/update.sh b/pkgs/development/python-modules/mypy-boto3/update.sh
index c1e929e2d2a9..78a5d6ba59d6 100755
--- a/pkgs/development/python-modules/mypy-boto3/update.sh
+++ b/pkgs/development/python-modules/mypy-boto3/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq nixpkgs-fmt nix-update xmlstarlet
+#!nix-shell -i bash -p curl jq nixfmt-tree nix-update xmlstarlet
 
 set -eu -o pipefail
 
@@ -383,7 +383,7 @@ for package in "${packages[@]}"; do
       { print }
     ' ${source_file}
 
-    nixfmt ${source_file}
+    treefmt ${source_file}
 
     git commit ${source_file} -m "python3Packages.${package}: ${old_version} -> ${version}"
   fi
