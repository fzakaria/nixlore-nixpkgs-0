From: "first-uninteresting-username" <janekmusin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] slack: record bundled Electron version
Date: Sun, 22 Nov 2026 20:42:58 +0000
Message-ID: <591836.patch.260287a1a2ee@nixpkgs.nixlore.dev>
In-Reply-To: <591836@nixpkgs.nixlore.dev>
References: <591836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591836/commits/260287a1a2ee34e060422547dc1e02918a7543e9
X-GitHub-Login: first-uninteresting-username
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sl/slack/package.nix |  6 +++++-
 pkgs/by-name/sl/slack/sources.nix |  2 ++
 pkgs/by-name/sl/slack/update.sh   | 25 ++++++++++++++++++++++---
 3 files changed, 29 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sl/slack/package.nix b/pkgs/by-name/sl/slack/package.nix
index bdd7cad8659e..158de6c20bc4 100644
--- a/pkgs/by-name/sl/slack/package.nix
+++ b/pkgs/by-name/sl/slack/package.nix
@@ -8,11 +8,15 @@
 let
   inherit (stdenvNoCC.hostPlatform) system;
   sources = import ./sources.nix { inherit fetchurl; };
+  source = sources.${system} or sources.x86_64-linux;
 
   pname = "slack";
 
   passthru = {
     updateScript = ./update.sh;
+  }
+  // lib.optionalAttrs (source ? electronVersion) {
+    inherit (source) electronVersion;
   };
 
   meta = {
@@ -35,5 +39,5 @@ let
 in
 callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
   inherit pname passthru meta;
-  inherit (sources.${system} or sources.x86_64-linux) version src;
+  inherit (source) version src;
 }
diff --git a/pkgs/by-name/sl/slack/sources.nix b/pkgs/by-name/sl/slack/sources.nix
index 42a6ade108cd..cd1c02b393dc 100644
--- a/pkgs/by-name/sl/slack/sources.nix
+++ b/pkgs/by-name/sl/slack/sources.nix
@@ -4,6 +4,7 @@
 {
   aarch64-darwin = {
     version = "4.53.287";
+    electronVersion = "45.2.3";
     src = fetchurl {
       url = "https://downloads.slack-edge.com/desktop-releases/mac/arm64/4.53.287/Slack-4.53.287-macOS.dmg";
       hash = "sha256-TUt5TPygdtQ4EiaTiJF572xZBmojlBO3bfm1HG3RQII=";
@@ -11,6 +12,7 @@
   };
   x86_64-linux = {
     version = "4.53.287";
+    electronVersion = "45.2.3";
     src = fetchurl {
       url = "https://downloads.slack-edge.com/desktop-releases/linux/x64/4.53.287/slack-desktop-4.53.287-amd64.deb";
       hash = "sha256-wgV/Ih5BJ1t+rcW2WO3AAolGa2+1XJEsWJSDH2kA+Wk=";
diff --git a/pkgs/by-name/sl/slack/update.sh b/pkgs/by-name/sl/slack/update.sh
index 1001f3e1c32a..b56784d2e73f 100755
--- a/pkgs/by-name/sl/slack/update.sh
+++ b/pkgs/by-name/sl/slack/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -i bash --pure -p cacert curl jq nix
+#! nix-shell -i bash --pure -p cacert curl dpkg jq nix undmg
 
 set -euo pipefail
 
@@ -14,8 +14,25 @@ x86_64_linux_version=$(jq -r .version <<< "$x86_64_linux_data")
 aarch64_darwin_url=$(jq -r .download_url <<< "$aarch64_darwin_data")
 x86_64_linux_url=$(jq -r .download_url <<< "$x86_64_linux_data")
 
-aarch64_darwin_hash=$(nix-prefetch-url "$aarch64_darwin_url")
-x86_64_linux_hash=$(nix-prefetch-url "$x86_64_linux_url")
+{
+  read -r aarch64_darwin_hash
+  read -r aarch64_darwin_path
+} < <(nix-prefetch-url --print-path "$aarch64_darwin_url")
+{
+  read -r x86_64_linux_hash
+  read -r x86_64_linux_path
+} < <(nix-prefetch-url --print-path "$x86_64_linux_url")
+
+x86_64_linux_electron_version=$(dpkg-deb --fsys-tarfile "$x86_64_linux_path" | tar -xO ./usr/lib/slack/version)
+
+dmg_dir=$(mktemp -d)
+trap 'rm -rf "$dmg_dir"' EXIT
+(cd "$dmg_dir" && undmg "$aarch64_darwin_path" >/dev/null)
+aarch64_darwin_electron_version=$(
+  grep -A1 '<key>CFBundleVersion</key>' \
+    "$dmg_dir/Slack.app/Contents/Frameworks/Electron Framework.framework/Resources/Info.plist" |
+    sed -n 's|.*<string>\(.*\)</string>.*|\1|p'
+)
 
 # use friendlier hashes
 
@@ -29,6 +46,7 @@ cat >sources.nix <<EOF
 {
   aarch64-darwin = {
     version = "$aarch64_darwin_version";
+    electronVersion = "$aarch64_darwin_electron_version";
     src = fetchurl {
       url = "$aarch64_darwin_url";
       hash = "$aarch64_darwin_hash";
@@ -36,6 +54,7 @@ cat >sources.nix <<EOF
   };
   x86_64-linux = {
     version = "$x86_64_linux_version";
+    electronVersion = "$x86_64_linux_electron_version";
     src = fetchurl {
       url = "$x86_64_linux_url";
       hash = "$x86_64_linux_hash";
