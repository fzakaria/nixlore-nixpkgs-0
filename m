From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickup: fix upgrade script
Date: Thu, 16 Jul 2026 14:56:37 +0000
Message-ID: <542610.patch.41b3f70b7f8f@nixpkgs.nixlore.dev>
In-Reply-To: <542610@nixpkgs.nixlore.dev>
References: <542610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542610/commits/41b3f70b7f8fc80fba8f164fc7294e47b80f538e
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickup/package.nix | 61 +++++++++++++++--------------
 1 file changed, 32 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index 6f77e0149a61..372386773a2f 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -56,35 +56,38 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "update-clickup";
-    runtimeInputs = [
-      curl
-      common-updater-scripts
-    ];
-    text = ''
-      upstream_version="$(curl --silent --location --range 0-0 --dump-header - --output /dev/null https://desktop.clickup.com/linux | grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
-
-      current_version="$(nix-instantiate --eval --strict -A clickup.version | tr -d '"')"
-
-      if [[ "$current_version" = "$upstream_version" ]]; then
-        echo "clickup is already up-to-date at $current_version"
-        exit 0
-      fi
-
-      echo "Updating clickup from $current_version to $upstream_version"
-
-      echo "Saving new version to archive.org..."
-      archived_url="$(curl --silent --max-time 600 --output /dev/null --dump-header - "https://web.archive.org/save/https://desktop.clickup.com/linux" | grep --ignore-case '^location:' | tr -d '\r' | cut -d' ' -f2)"
-
-      if [[ -z "$archived_url" || "$archived_url" != *"web.archive.org/web/"* ]]; then
-        echo "error: failed to archive URL on archive.org" >&2
-        exit 1
-      fi
-
-      update-source-version clickup "$upstream_version" "" "$archived_url"
-    '';
-  });
+  passthru = {
+    packageSource = src;
+    updateScript = lib.getExe (writeShellApplication {
+      name = "update-clickup";
+      runtimeInputs = [
+        curl
+        common-updater-scripts
+      ];
+      text = ''
+        upstream_version="$(curl --silent --location --range 0-0 --dump-header - --output /dev/null https://desktop.clickup.com/linux | grep --only-matching --extended-regexp '[0-9]+\.[0-9]+\.[0-9]+')"
+
+        current_version="$(nix-instantiate --eval --strict -A clickup.version | tr -d '"')"
+
+        if [[ "$current_version" = "$upstream_version" ]]; then
+          echo "clickup is already up-to-date at $current_version"
+          exit 0
+        fi
+
+        echo "Updating clickup from $current_version to $upstream_version"
+
+        echo "Saving new version to archive.org..."
+        archived_url="$(curl --silent --max-time 600 --output /dev/null --dump-header - "https://web.archive.org/save/https://desktop.clickup.com/linux" | grep --ignore-case '^location:' | tr -d '\r' | cut -d' ' -f2)"
+
+        if [[ -z "$archived_url" || "$archived_url" != *"web.archive.org/web/"* ]]; then
+          echo "error: failed to archive URL on archive.org" >&2
+          exit 1
+        fi
+
+        update-source-version --source-key=passthru.packageSource clickup "$upstream_version" "" "$archived_url"
+      '';
+    });
+  };
 
   meta = {
     description = "All in one project management solution";
