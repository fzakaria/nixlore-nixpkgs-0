From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] intel-oneapi.{base,hpc}.updateScript: reconstruct _offline.sh URLs if not present
Date: Fri, 20 Mar 2026 22:07:11 +0000
Message-ID: <501780.patch.3338bc567af7@nixpkgs.nixlore.dev>
In-Reply-To: <501780@nixpkgs.nixlore.dev>
References: <501780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501780/commits/3338bc567af738d0a7d8ca8da0554f5ad589929b
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-oneapi/default.nix           | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/intel-oneapi/default.nix b/pkgs/development/libraries/intel-oneapi/default.nix
index 211ad48f8259..4ce65a951b50 100644
--- a/pkgs/development/libraries/intel-oneapi/default.nix
+++ b/pkgs/development/libraries/intel-oneapi/default.nix
@@ -150,18 +150,22 @@
           | htmlq 'code' --text \
           | grep "wget.*$pname.*sh")"
 
-        regex="wget (.*$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)_offline[.]sh)"
+        # _offline is optional: Intel sometimes only links the online installer, which shares the same UUID and version.
+        regex="wget (https://registrationcenter-download[.]intel[.]com/akdlm/IRC_NAS/([0-9a-z-]+)/$pname.([0-9]+)[.]([0-9]+)[.]([0-9]+)[.]([0-9]+)(_offline)?[.]sh)"
         if [[ "$wget_command" =~ $regex ]]; then
-            url="''${BASH_REMATCH[1]}"
-            versionYear="''${BASH_REMATCH[2]}"
-            versionMajor="''${BASH_REMATCH[3]}"
-            versionMinor="''${BASH_REMATCH[4]}"
-            versionRel="''${BASH_REMATCH[5]}"
+            uuid="''${BASH_REMATCH[2]}"
+            versionYear="''${BASH_REMATCH[3]}"
+            versionMajor="''${BASH_REMATCH[4]}"
+            versionMinor="''${BASH_REMATCH[5]}"
+            versionRel="''${BASH_REMATCH[6]}"
         else
             echo "'$wget_command' does not match the expected format $regex" >&2
             exit 1
         fi
 
+        # Always reconstruct to point at the offline installer
+        url="https://registrationcenter-download.intel.com/akdlm/IRC_NAS/$uuid/$pname-$versionYear.$versionMajor.$versionMinor.''${versionRel}_offline.sh"
+
         if grep -qF "url = \"$url\"" "$file"; then
             echo "The URL is the same ($url), skipping update" >&2
             exit 0
