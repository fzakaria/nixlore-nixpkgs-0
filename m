From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] intel-oneapi-toolkit: make version a plain string
Date: Tue, 20 Oct 2026 22:53:56 +0000
Message-ID: <576585.patch.b35e38b10f56@nixpkgs.nixlore.dev>
In-Reply-To: <576585@nixpkgs.nixlore.dev>
References: <576585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576585/commits/b35e38b10f56a396ff4b080e18784a1947b0b81b
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous version was causing the update bot to trip, as it checks for the old version to be present as a string; see https://nixpkgs-update-logs.nixos.org/intel-oneapi-toolkit/2026-10-17.log
---
 .../in/intel-oneapi-toolkit/package.nix       | 21 ++++++-------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 5b019bc8221c..a890d3b7d481 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -127,12 +127,9 @@ let
             exit 1
         fi
 
-        regex="$pname-([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)_offline[.]sh"
+        regex="$pname-([0-9]+[.][0-9]+[.][0-9]+[.][0-9]+)_offline[.]sh"
         if [[ "$filename" =~ $regex ]]; then
-            versionYear="''${BASH_REMATCH[1]}"
-            versionMajor="''${BASH_REMATCH[2]}"
-            versionMinor="''${BASH_REMATCH[3]}"
-            versionRel="''${BASH_REMATCH[4]}"
+            version="''${BASH_REMATCH[1]}"
         else
             echo "'$filename' does not match the expected format $regex" >&2
             exit 1
@@ -146,10 +143,7 @@ let
         echo "The new download URL is $url, prefetching it to store" >&2
         hash="$(nix hash convert --hash-algo sha256 "$(nix-prefetch-url --quiet "$url")")"
 
-        sed -i "s|versionYear = \".*\";|versionYear = \"$versionYear\";|" "$file"
-        sed -i "s|versionMajor = \".*\";|versionMajor = \"$versionMajor\";|" "$file"
-        sed -i "s|versionMinor = \".*\";|versionMinor = \"$versionMinor\";|" "$file"
-        sed -i "s|versionRel = \".*\";|versionRel = \"$versionRel\";|" "$file"
+        sed -i "s|^  version = \".*\";|  version = \"$version\";|" "$file"
         sed -i "s|url = \".*\";|url = \"$url\";|" "$file"
         sed -i "s|hash = \".*\";|hash = \"$hash\";|" "$file"
       '';
@@ -218,12 +212,9 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-oneapi-toolkit";
 
-  versionYear = "2026";
-  versionMajor = "0";
-  versionMinor = "1";
-  versionRel = "27";
-
-  version = "${finalAttrs.versionYear}.${finalAttrs.versionMajor}.${finalAttrs.versionMinor}.${finalAttrs.versionRel}";
+  version = "2026.0.1.27";
+  versionYear = lib.versions.major finalAttrs.version;
+  versionMajor = lib.versions.minor finalAttrs.version;
 
   strictDeps = true;
   __structuredAttrs = true;
