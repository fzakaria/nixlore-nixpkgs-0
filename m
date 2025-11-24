From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] floorp: fix update.sh
Date: Mon, 24 Nov 2025 06:27:04 +0000
Message-ID: <464479.patch.a2c8bbe3d31f@nixpkgs.nixlore.dev>
In-Reply-To: <464479@nixpkgs.nixlore.dev>
References: <464479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464479/commits/a2c8bbe3d31f25e466c2bde633fd7f09a4900121
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fl/floorp-bin-unwrapped/package.nix       |  1 +
 .../by-name/fl/floorp-bin-unwrapped/update.sh | 30 +++++++++++++++++--
 2 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
index 10514ec51d32..b76e14f6d2f4 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
@@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = builtins.attrNames sources;
     hydraPlatforms = [ ];
     maintainers = with lib.maintainers; [
+      caniko
       christoph-heiss
     ];
     mainProgram = "floorp";
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
index 3d0b87d688f2..1d352699b56c 100755
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/update.sh
@@ -4,7 +4,7 @@
 set -e
 
 dirname="$(dirname "$0")"
-currentVersion=$(nix eval --raw -f . floorp-bin-unwrapped.version)
+currentVersion=$(nix-shell -p jq --run "jq -r '.version' '$dirname/sources.json'")
 
 owner=Floorp-Projects
 repo=Floorp
@@ -14,9 +14,32 @@ release=$(curl -s "https://api.github.com/repos/$owner/$repo/releases/latest")
 latestTag=$(jq -r ".tag_name" <<<"$release")
 latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
 
+# Check if version is the same but hashes might have changed
 if [[ "$currentVersion" == "$latestVersion" ]]; then
-    echo "Floorp is up-to-date: ${currentVersion}"
-    exit 0
+    # Compare all platform hashes to detect asset updates
+    currentSources=$(jq -c '.sources | to_entries | sort_by(.key) | map(.value.sha256)' "$dirname/sources.json")
+    latestSources=$(jq -c '
+      .assets
+      | map(select(.name | (endswith(".tar.xz") or endswith(".dmg"))))
+      | map({url: .browser_download_url, sha256: (.digest | split(":").[1])})
+      | map(
+          if .url | contains("linux-aarch64") then {key: "aarch64-linux", value: .sha256}
+          elif .url | contains("linux-x86_64") then {key: "x86_64-linux", value: .sha256}
+          elif .url | contains("macOS-universal") then [{key: "aarch64-darwin", value: .sha256}, {key: "x86_64-darwin", value: .sha256}]
+          else null end
+        )
+      | flatten
+      | map(select(. != null))
+      | sort_by(.key)
+      | map(.value)
+    ' <<<"$release")
+
+    if [[ "$currentSources" == "$latestSources" ]]; then
+        echo "Floorp is up-to-date: ${currentVersion}"
+        exit 0
+    else
+        echo "Floorp ${currentVersion} has updated assets"
+    fi
 fi
 
 jq '
@@ -38,6 +61,7 @@ jq '
           else null end
         )
       | flatten
+      | map(select(. != null))
       | from_entries
     )
   }
