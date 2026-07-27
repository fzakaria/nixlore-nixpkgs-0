From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] mpg123: use pcre2grep for update version
Date: Mon, 27 Jul 2026 15:02:00 +0000
Message-ID: <546333.patch.aefe7c70ba6f@nixpkgs.nixlore.dev>
In-Reply-To: <546333@nixpkgs.nixlore.dev>
References: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333/commits/aefe7c70ba6f07a87ad7b3874c8e243929ceb457
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpg123/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpg123/package.nix b/pkgs/by-name/mp/mpg123/package.nix
index ba833af09dc8..9bba89330c5c 100644
--- a/pkgs/by-name/mp/mpg123/package.nix
+++ b/pkgs/by-name/mp/mpg123/package.nix
@@ -81,13 +81,13 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = writeScript "update-mpg123" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
       set -eu -o pipefail
 
       # Expect the text in format of '<a href="download/mpg123-1.32.6.tar.bz2">'
       new_version="$(curl -s https://mpg123.org/download.shtml |
-          pcregrep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
+          pcre2grep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
       update-source-version ${finalAttrs.pname} "$new_version"
     '';
   };
