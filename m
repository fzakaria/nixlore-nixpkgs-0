From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-oneapi-toolkit: drive updateScript off Intel's productsinfo API
Date: Thu, 25 Jun 2026 16:11:18 +0000
Message-ID: <535322.patch.6814bd04b1ef@nixpkgs.nixlore.dev>
In-Reply-To: <535322@nixpkgs.nixlore.dev>
References: <535322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535322/commits/6814bd04b1eff489a22f851dbf080239ed23cde2
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 4.8 (1M)
---
 .../in/intel-oneapi-toolkit/package.nix       | 71 ++++++++++++++-----
 1 file changed, 52 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 8ef0acbcb4e7..453ebdbe2e92 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -13,7 +13,7 @@
   writableTmpDirAsHomeHook,
   writeShellApplication,
   curl,
-  htmlq,
+  jq,
   common-updater-scripts,
   zlib,
   rdma-core,
@@ -70,7 +70,7 @@ let
       name = "update-intel-oneapi";
       runtimeInputs = [
         curl
-        htmlq
+        jq
         common-updater-scripts
       ];
       text = ''
@@ -81,27 +81,60 @@ let
 
         echo 'Figuring out the download URL' >&2
 
-        # Intel helpfully gives us a wget command to run so that we can download the toolkit installer, as part of their product page.
-        # This variable will contain that command (wget https://...), we will extract the URL from it.
-        wget_command="$(curl "$download_page" \
-          | htmlq 'code' --text \
-          | grep "wget.*$pname.*sh")"
+        # NOTE: Do NOT scrape the `wget ...` command that Intel renders on the
+        # product page. Intel updates that snippet by hand and occasionally forgets
+        # to (e.g. 2026.0.1 shipped while the snippet still pointed at 2026.0.0.198).
+        # Instead we drive the same API the page's own JavaScript uses to populate the version/checksum panel:
+        #
+        #   1. The product page references a per-product config JSON under
+        #      .../uswd-json-files/oneapi-toolkit/toolkit-<ver>.json
+        #   2. That config carries Intel's internal IRC component UUID for the
+        #      toolkit (irc.unbundledComponents."oneapi-toolkit"[0]).
+        #   3. /libs/apps/intel/idz/productsinfo?downloadId=<uuid> returns the live
+        #      file list, each entry with the real url + checksums + version.
+        #      We then pick the Linux offline installer (.sh) from that list.
 
-        # _offline is optional: Intel sometimes only links the online installer, which shares the same UUID and version.
-        regex="wget (https://registrationcenter-download[.]intel[.]com/akdlm/IRC_NAS/([0-9a-z-]+)/$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)(_offline)?[.]sh)"
-        if [[ "$wget_command" =~ $regex ]]; then
-            uuid="''${BASH_REMATCH[2]}"
-            versionYear="''${BASH_REMATCH[3]}"
-            versionMajor="''${BASH_REMATCH[4]}"
-            versionMinor="''${BASH_REMATCH[5]}"
-            versionRel="''${BASH_REMATCH[6]}"
-        else
-            echo "'$wget_command' does not match the expected format $regex" >&2
+        # 1. Discover the config JSON the page links to
+        config_path="$(curl -fsS "$download_page" \
+          | grep -oE '/content/dam/[^"]*uswd-json-files/oneapi-toolkit/[^"]+[.]json' \
+          | head -n1)"
+        if [[ -z "$config_path" ]]; then
+            echo "Could not find the toolkit config JSON on $download_page" >&2
+            exit 1
+        fi
+
+        # 2. Extract the IRC component UUID
+        component_id="$(curl -fsS "https://www.intel.com$config_path" \
+          | jq -r '.irc.unbundledComponents."oneapi-toolkit"[0]')"
+        if [[ -z "$component_id" || "$component_id" == "null" ]]; then
+            echo "Could not extract the IRC component UUID from $config_path" >&2
+            exit 1
+        fi
+
+        # 3. Resolve the component to its live file list and pick the Linux
+        # offline installer
+        # NOTE: Intel's field name really is misspelled "downlaodFileName"
+        file_entry="$(curl -fsS "https://www.intel.com/libs/apps/intel/idz/productsinfo?downloadId=$component_id" \
+          | jq -r '[.. | objects | select(.downlaodFileName? != null)
+                    | select(.operatingSystem == "linux")
+                    | select(.downlaodFileName | test("_offline[.]sh$"))][0]')"
+        url="$(echo "$file_entry" | jq -r '.url')"
+        filename="$(echo "$file_entry" | jq -r '.downlaodFileName')"
+        if [[ -z "$url" || "$url" == "null" ]]; then
+            echo "Could not find a Linux offline (.sh) installer for component $component_id" >&2
             exit 1
         fi
 
-        # Always reconstruct to point at the offline installer
-        url="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$uuid/$pname-$versionYear.$versionMajor.$versionMinor.''${versionRel}_offline.sh"
+        regex="$pname-([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)_offline[.]sh"
+        if [[ "$filename" =~ $regex ]]; then
+            versionYear="''${BASH_REMATCH[1]}"
+            versionMajor="''${BASH_REMATCH[2]}"
+            versionMinor="''${BASH_REMATCH[3]}"
+            versionRel="''${BASH_REMATCH[4]}"
+        else
+            echo "'$filename' does not match the expected format $regex" >&2
+            exit 1
+        fi
 
         if grep -qF "url = \"$url\"" "$file"; then
             echo "The URL is the same ($url), skipping update" >&2
