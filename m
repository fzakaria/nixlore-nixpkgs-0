From: "crertel" <chris@kedagital.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: fix update script exit handling
Date: Wed, 16 Sep 2026 19:48:20 +0000
Message-ID: <564006.patch.89b169225d71@nixpkgs.nixlore.dev>
In-Reply-To: <564006@nixpkgs.nixlore.dev>
References: <564006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564006/commits/89b169225d717f2b69f558069eea84320838c84e
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The per-arch `... | grep -q 'nothing to do' && exit` made the script
return non-zero after a successful update (grep's 1 became the loop's
and thus the script's exit status), and bailed out entirely on the first
already-current arch instead of moving on to the others. Any real
failure of update-source-version was also masked by the pipeline.

Call update-source-version directly so that with set -e any failure
propagates. Pass -f to curl so an HTTP error fails instead of producing
a garbage version string. Compare the upstream version against the
current one before fetching, so an up-to-date run no longer downloads
~1 GB per platform just to be told there is nothing to do.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/lm/lmstudio/update.sh | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/update.sh b/pkgs/by-name/lm/lmstudio/update.sh
index 6f49146c4acf..ed94e0373491 100755
--- a/pkgs/by-name/lm/lmstudio/update.sh
+++ b/pkgs/by-name/lm/lmstudio/update.sh
@@ -3,17 +3,31 @@
 
 set -euo pipefail
 
-for system in "aarch64-darwin darwin/arm64" "x86_64-linux linux/x64" "aarch64-linux linux/arm64"; do
+SUPPORTED_SYSTEMS=(
+  "aarch64-darwin darwin/arm64"
+  "x86_64-linux linux/x64"
+  "aarch64-linux linux/arm64"
+)
+
+for system in "${SUPPORTED_SYSTEMS[@]}"; do
   # shellcheck disable=SC2086
   set -- ${system} # split string into variables $1 and $2
 
   arch="${1}"
   platform="${2}"
 
-  url=$(curl -ILs -o /dev/null -w %{url_effective} "https://lmstudio.ai/download/latest/${platform}")
+  url=$(curl -fILs -o /dev/null -w '%{url_effective}' "https://lmstudio.ai/download/latest/${platform}")
   version="$(echo "${url}" | cut -d/ -f6)"
+
+  # compare versions before fetching, the installers are ~1 GB each
+  currentVersion=$(nix-instantiate --eval --raw --argstr system "${arch}" -A lmstudio.version)
+  if [[ "${currentVersion}" == "${version}" ]]; then
+    echo "lmstudio (${arch}) is up-to-date: ${version}"
+    continue
+  fi
+
   hash=$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 "$(nix-prefetch-url "${url}")")
 
-  update-source-version lmstudio "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}" \
-    2> >(tee /dev/stderr) | grep -q "nothing to do" && exit
+  # any failure propagates via set -e
+  update-source-version lmstudio "${version}" "${hash}" --system="${arch}" --version-key="version_${arch}"
 done
