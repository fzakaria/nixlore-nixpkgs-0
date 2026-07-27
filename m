From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] valgrind: use pcre2grep for update version
Date: Mon, 27 Jul 2026 15:02:09 +0000
Message-ID: <546333.patch.dc35e1751fe6@nixpkgs.nixlore.dev>
In-Reply-To: <546333@nixpkgs.nixlore.dev>
References: <546333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546333/commits/dc35e1751fe6254ad87fb958c9a38f53727f24c8
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
index e623d242bfb0..5d35de4c81d2 100644
--- a/pkgs/by-name/va/valgrind/package.nix
+++ b/pkgs/by-name/va/valgrind/package.nix
@@ -91,14 +91,14 @@ stdenv.mkDerivation rec {
   passthru = {
     updateScript = writeScript "update-valgrind" ''
       #!/usr/bin/env nix-shell
-      #!nix-shell -i bash -p curl pcre common-updater-scripts
+      #!nix-shell -i bash -p curl pcre2 common-updater-scripts
 
       set -eu -o pipefail
 
       # Expect the text in format of:
       #  'Current release: <a href="/downloads/current.html#current">valgrind-3.19.0</a>'
       new_version="$(curl -s https://valgrind.org/ |
-          pcregrep -o1 'Current release: .*>valgrind-([0-9.]+)</a>')"
+          pcre2grep -o1 'Current release: .*>valgrind-([0-9.]+)</a>')"
       update-source-version ${pname} "$new_version"
     '';
   };
