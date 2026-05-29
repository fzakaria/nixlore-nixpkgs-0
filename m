From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ethtool: migrate update script to pcre2grep
Date: Fri, 29 May 2026 09:29:20 +0000
Message-ID: <525503.patch.8e7383b2f5ad@nixpkgs.nixlore.dev>
In-Reply-To: <525503@nixpkgs.nixlore.dev>
References: <525503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525503/commits/8e7383b2f5adf49319554916dc5fc26dbd276891
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethtool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/ethtool/package.nix b/pkgs/by-name/et/ethtool/package.nix
index cc7c0f94bcef..bd0c1320e711 100644
--- a/pkgs/by-name/et/ethtool/package.nix
+++ b/pkgs/by-name/et/ethtool/package.nix
@@ -29,14 +29,14 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = writeScript "update-ethtool" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
       set -eu -o pipefail
 
       # Expect the text in format of '<a href="ethtool-VER.tar.xz">...</a>'
       # The page always lists versions newest to oldest. Pick the first one.
       new_version="$(curl -s https://mirrors.edge.kernel.org/pub/software/network/ethtool/ |
-          pcregrep -o1 '<a href="ethtool-([0-9.]+)[.]tar[.]xz">' |
+          pcre2grep -o1 '<a href="ethtool-([0-9.]+)[.]tar[.]xz">' |
           head -n1)"
       update-source-version ethtool "$new_version"
     '';
