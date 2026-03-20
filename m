From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] intel-oneapi.{base,hpc}.updateScript: unbreak
Date: Fri, 20 Mar 2026 22:07:09 +0000
Message-ID: <501780.patch.a8da18f2c01a@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/a8da18f2c01af19789c863fe403785dd1f0236a2
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-oneapi/default.nix            | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 7aa5ba13bb16..78651e36526d 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -129,7 +129,7 @@
       downloadPage,
       file,
     }:
-    writeShellApplication {
+    lib.getExe (writeShellApplication {
       name = "update-intel-oneapi";
       runtimeInputs = [
         curl
@@ -141,7 +141,7 @@
         download_page=${lib.escapeShellArg downloadPage}
         pname=${lib.escapeShellArg pname}
         nixpkgs="$(git rev-parse --show-toplevel)"
-        packageDir="$nixpkgs/pkgs/by-name/in/intel-oneapi"
+        packageDir="$nixpkgs/pkgs/development/libraries/intel-oneapi"
         file="$packageDir"/${lib.escapeShellArg file}
 
         echo 'Figuring out the download URL' >&2
@@ -164,13 +164,14 @@
             exit 1
         fi
 
-        if [[ "$(grep 'url =' "$file")" =~ "$url" ]] && [[ "''${BASH_REMATCH[0]}" == "$url" ]]; then
+        if grep -qF "url = \"$url\"" "$file"; then
             echo "The URL is the same ($url), skipping update" >&2
-        else
-            echo "The new download URL is $url, prefetching it to store" >&2
-            hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")"
+            exit 0
         fi
 
+        echo "The new download URL is $url, prefetching it to store" >&2
+        hash="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --quiet "$url")")"
+
         sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
         sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
         sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
@@ -178,7 +179,7 @@
         sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
         sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
       '';
-    };
+    });
 
   base = callPackage ./base.nix { };
   hpc = callPackage ./hpc.nix { };
