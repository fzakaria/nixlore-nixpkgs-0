From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] argyllcms: use pcre2grep for update version
Date: Mon, 27 Jul 2026 15:01:55 +0000
Message-ID: <546333.patch.bc1d9ca2d807@nixpkgs.nixlore.dev>
In-Reply-To: <546333@nixpkgs.nixlore.dev>
References: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333/commits/bc1d9ca2d8076af669aa6ccbd10e69b7d75cfb33
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 2b04d47a936b..d72d87f157a6 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -171,13 +171,13 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = writeScript "update-argyllcms" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
       set -eu -o pipefail
 
       # Expect the text in format of 'Current Version 3.0.1 (19th October 2023)'
       new_version="$(curl -s https://www.argyllcms.com/ |
-          pcregrep -o1 '>Current Version ([0-9.]+) ')"
+          pcre2grep -o1 '>Current Version ([0-9.]+) ')"
       update-source-version ${pname} "$new_version"
     '';
   };
