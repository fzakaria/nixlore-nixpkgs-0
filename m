From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode-unstable-bin: 1.16.0+20250805git769469683 -> 1.17.0+20260923gite1227827a
Date: Wed, 23 Sep 2026 19:55:01 +0000
Message-ID: <566303.patch.8547e8d7b069@nixpkgs.nixlore.dev>
In-Reply-To: <566303@nixpkgs.nixlore.dev>
References: <566303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566303/commits/8547e8d7b06945d831b71fd708c4016625e531ff
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nightlies are now published as `renode-<version>.linux.tar.gz`; the
`linux-dotnet` ones stopped at 1.16.1+20260623git3f5a91013.

Fix the update script and move it to update.sh:
- match the new `.linux.tar.gz` nightlies (and not `renode-latest.*` or
  releases), sorting by build date instead of relying on the listing order;
- call update-source-version on `renode-unstable-bin` instead of `pname`
  (`renode-unstable`), which since the rename points to the source-built
  package and made the script fail with "Both the old and new source
  hashes of 'renode-unstable.src' were equivalent".

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../re/renode-unstable-bin/package.nix        | 28 +++----------------
 pkgs/by-name/re/renode-unstable-bin/update.sh | 23 +++++++++++++++
 2 files changed, 27 insertions(+), 24 deletions(-)
 create mode 100755 pkgs/by-name/re/renode-unstable-bin/update.sh

diff --git a/pkgs/by-name/re/renode-unstable-bin/package.nix b/pkgs/by-name/re/renode-unstable-bin/package.nix
index ddfca5a5b4ce..ec63195bca3f 100644
--- a/pkgs/by-name/re/renode-unstable-bin/package.nix
+++ b/pkgs/by-name/re/renode-unstable-bin/package.nix
@@ -1,38 +1,18 @@
 {
   fetchurl,
   renode-bin,
-  writeScript,
 }:
 
 renode-bin.overrideAttrs (
   finalAttrs: _: {
     pname = "renode-unstable";
-    version = "1.16.0+20250805git769469683";
+    version = "1.17.0+20260923gite1227827a";
 
     src = fetchurl {
-      url = "https://builds.renode.io/renode-${finalAttrs.version}.linux-dotnet.tar.gz";
-      hash = "sha256-UZSfdJ14igoqaFCwCZmy29MfKZcxr7j8RtI/epHs2WI=";
+      url = "https://builds.renode.io/renode-${finalAttrs.version}.linux.tar.gz";
+      hash = "sha256-a/iJjN14eZRy+1AKvWk0Fpxri1JJouKqMp4nad8VGkk=";
     };
 
-    passthru.updateScript =
-      let
-        versionRegex = "[0-9\\.\\+]+[^\\+]*.";
-      in
-      writeScript "${finalAttrs.pname}-updater" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused pup
-
-        latestVersion=$(
-          curl -sS https://builds.renode.io \
-            | pup 'a text{}' \
-            | egrep 'renode-${versionRegex}\.linux-dotnet\.tar\.gz' \
-            | head -n1 \
-            | sed -e 's,renode-\(.*\)\.linux-dotnet\.tar\.gz,\1,g'
-        )
-
-        update-source-version ${finalAttrs.pname} "$latestVersion" \
-          --file=pkgs/by-name/re/${finalAttrs.pname}/package.nix \
-          --system=x86_64-linux
-      '';
+    passthru.updateScript = ./update.sh;
   }
 )
diff --git a/pkgs/by-name/re/renode-unstable-bin/update.sh b/pkgs/by-name/re/renode-unstable-bin/update.sh
new file mode 100755
index 000000000000..00f8c668a265
--- /dev/null
+++ b/pkgs/by-name/re/renode-unstable-bin/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils curl gnugrep gnused pup
+
+set -euo pipefail
+
+latestVersion=$(
+  curl -sS https://builds.renode.io \
+    | pup 'a text{}' \
+    | grep -oE '^renode-[0-9.]+\+[0-9]{8}git[0-9a-f]+\.linux\.tar\.gz$' \
+    | sed -E 's/^renode-(([0-9.]+)\+([0-9]{8})git[0-9a-f]+)\.linux\.tar\.gz$/\3 \1/' \
+    | sort -k1,1n -k2,2V \
+    | tail -n1 \
+    | cut -d' ' -f2
+)
+
+if [[ -z "$latestVersion" ]]; then
+  echo "error: could not find the latest nightly on https://builds.renode.io" >&2
+  exit 1
+fi
+
+update-source-version renode-unstable-bin "$latestVersion" \
+  --file=pkgs/by-name/re/renode-unstable-bin/package.nix \
+  --system=x86_64-linux
