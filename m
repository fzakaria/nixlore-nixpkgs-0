From: "Jonathan Stacks" <jonstacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sprite: 0.0.1-rc48 -> 2026-10-20
Date: Tue, 20 Oct 2026 05:53:58 +0000
Message-ID: <576253.patch.56d423dd2460@nixpkgs.nixlore.dev>
In-Reply-To: <576253@nixpkgs.nixlore.dev>
References: <576253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576253/commits/56d423dd2460b81eab17e204518dd4e82a02ebe6
X-GitHub-Login: jonstacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow the current release feed; the old release-candidate endpoint is
stuck at rc48. Upstream now publishes standalone binaries rather than
tarballs, with renamed platform identifiers.

Fetch all platform hashes before updating the package to avoid leaving a
partial update when a download fails.

Release manifest:
https://sprites.dev/dl/client/2026-10-20/manifest.json

Signed-off-by: Jonathan Stacks <jonstacks@users.noreply.github.com>
Assisted-by: Copilot SDK in VS Code (gpt-6.1-sol)
Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>
Signed-off-by: GitHub <noreply@github.com>
---
 pkgs/by-name/sp/sprite/package.nix | 18 ++++++-------
 pkgs/by-name/sp/sprite/update.sh   | 43 +++++++++++++-----------------
 2 files changed, 27 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/sp/sprite/package.nix b/pkgs/by-name/sp/sprite/package.nix
index d5164a094769..8e0ab3c9a0f8 100644
--- a/pkgs/by-name/sp/sprite/package.nix
+++ b/pkgs/by-name/sp/sprite/package.nix
@@ -9,28 +9,28 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sprite";
-  version = "0.0.1-rc48";
+  version = "2026-10-20";
 
   src = fetchurl {
-    url = "https://sprites-binaries.t3.storage.dev/client/v${finalAttrs.version}/sprite-${
-      if stdenv.hostPlatform.isLinux then "linux" else "darwin"
-    }-${if stdenv.hostPlatform.isx86_64 then "amd64" else "arm64"}.tar.gz";
+    url = "https://sprites.dev/dl/client/${finalAttrs.version}/sprite-${
+      if stdenv.hostPlatform.isLinux then "linux" else "macos"
+    }-${if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64"}";
     hash =
       {
-        aarch64-darwin = "sha256-HoYKvupDS4Lak5ce07yZ8VkgafzxlSI0YNb6pg+xRTg=";
-        aarch64-linux = "sha256-taj5QskS1bRgv0QFh9nu/IXUvzJCXGxiDP6lYPaL5tU=";
-        x86_64-linux = "sha256-UlgRQoNfiFTSIgaj67qcNriXEcorM0XPJC1Doy3HnP4=";
+        aarch64-darwin = "sha256-K1BuaGDZM2VKF26rU1WlYV8gi7lAh8RLbk/Nfw4trEU=";
+        aarch64-linux = "sha256-wklCt9euTfY0Iu/RHU3/7rw3Fuk5FpGL6KJa0IiE3Fw=";
+        x86_64-linux = "sha256-0SSkCc/bcyHvswm5flFZkftbDn5fEZ5jYdf94qLUCC8=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
-  sourceRoot = ".";
+  dontUnpack = true;
 
   nativeBuildInputs = [ makeWrapper ] ++ lib.optional stdenv.hostPlatform.isLinux autoPatchelfHook;
 
   installPhase = ''
     mkdir -p $out/bin
-    install -m 755 sprite $out/bin/
+    install -m 755 $src $out/bin/sprite
     wrapProgram $out/bin/sprite --set UPGRADE_CHECK false
   '';
 
diff --git a/pkgs/by-name/sp/sprite/update.sh b/pkgs/by-name/sp/sprite/update.sh
index 26e37dd7c763..402c4c71a2b3 100755
--- a/pkgs/by-name/sp/sprite/update.sh
+++ b/pkgs/by-name/sp/sprite/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix-prefetch
+#!nix-shell -i bash -p curl gnused nix
 
 set -o errexit
 set -o nounset
@@ -7,40 +7,33 @@ set -o pipefail
 
 dirname="$(dirname "$0")"
 
-updateHash()
+getHash()
 {
-    version=$1
-    archHash=$2
-    filetype=$3
+    local version=$1
+    local platform=$2
+    local url hash
 
-    url="https://sprites-binaries.t3.storage.dev/client/v$version/sprite-$filetype.tar.gz"
-    hash=$(nix-prefetch-url --type sha256 "$url")
-    sriHash="$(nix hash convert sha256:"$hash")"
-
-    sed -i "s|$archHash = \"[a-zA-Z0-9\/+-=]*\";|$archHash = \"$sriHash\";|g" "$dirname/package.nix"
-}
-
-updateVersion()
-{
-    sed -i "s/version = \".*\";/version = \"$1\";/g" "$dirname/package.nix"
+    url="https://sprites.dev/dl/client/$version/sprite-$platform"
+    hash=$(nix-prefetch-url --type sha256 "$url") || return
+    nix hash convert --hash-algo sha256 --to sri "$hash"
 }
 
 currentVersion=$(nix-instantiate --eval -E "with import ./. {}; sprite.version" | tr -d '"')
 
-# right now, the release channel returns an error, because no "stable" version
-# has been released; we have to rely on the release candidate for now.
-# TODO: drop /rc.txt when a release hits stable
-latestTag=$(curl -f https://sprites-binaries.t3.storage.dev/client/release.txt \
-         || curl -f https://sprites-binaries.t3.storage.dev/client/rc.txt)
-latestVersion="$(expr "$latestTag" : 'v\(.*\)')"
+latestVersion=$(curl -fsSL https://sprites.dev/dl/client/latest)
 
 if [[ "$currentVersion" == "$latestVersion" ]]; then
     echo "sprite is up-to-date: ${currentVersion}"
     exit 0
 fi
 
-updateVersion "$latestVersion"
+x86_64LinuxHash=$(getHash "$latestVersion" linux-x86_64)
+aarch64LinuxHash=$(getHash "$latestVersion" linux-aarch64)
+aarch64DarwinHash=$(getHash "$latestVersion" macos-aarch64)
 
-updateHash "$latestVersion" x86_64-linux   linux-amd64
-updateHash "$latestVersion" aarch64-linux  linux-arm64
-updateHash "$latestVersion" aarch64-darwin darwin-arm64
+sed -i \
+    -e "s|version = \".*\";|version = \"$latestVersion\";|" \
+    -e "s|x86_64-linux = \".*\";|x86_64-linux = \"$x86_64LinuxHash\";|" \
+    -e "s|aarch64-linux = \".*\";|aarch64-linux = \"$aarch64LinuxHash\";|" \
+    -e "s|aarch64-darwin = \".*\";|aarch64-darwin = \"$aarch64DarwinHash\";|" \
+    "$dirname/package.nix"
