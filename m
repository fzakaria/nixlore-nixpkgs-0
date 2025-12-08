From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] firefox-unwrapped: fix update script
Date: Mon, 08 Dec 2025 17:26:59 +0000
Message-ID: <469048.patch.31116e9fe400@nixpkgs.nixlore.dev>
In-Reply-To: <469048@nixpkgs.nixlore.dev>
References: <469048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469048/commits/31116e9fe400fbbb2fabe97856600e4f3e662fc7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xidel does not accept a --debug flag (any more?).

(cherry picked from commit b85ac500a13abc5f8080c74a9606b620e349b923)
---
 pkgs/applications/networking/browsers/firefox/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
index 596c2cb0a849..3dbd8f717414 100644
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ b/pkgs/applications/networking/browsers/firefox/update.nix
@@ -43,7 +43,7 @@ writeScript "update-${attrPath}" ''
   #  - removes trailing slash
   #  - sorts everything with semver in mind
   #  - picks up latest release
-  version=`xidel -s $url --extract "//a" | \
+  version=`xidel --trace -s $url --extract "//a" | \
            grep "^${versionPrefix}[0-9.]*${versionSuffix}/$" | \
            sed s/[/]$// | \
            sort --version-sort | \
