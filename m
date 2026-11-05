From: "nix-julia" <nix-julia2@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8188eus-aircrack: 2026-06-22 -> 2026-10-23 Assisted-by: DuckDuckGo AI Chat <ChatGPT gpt-6-luna>
Date: Thu, 05 Nov 2026 09:56:27 +0000
Message-ID: <583548.patch.f8ff73c98e24@nixpkgs.nixlore.dev>
In-Reply-To: <583548@nixpkgs.nixlore.dev>
References: <583548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583548/commits/f8ff73c98e245053ee9b952eb68e9e9a631a981d
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/rtl8188eus-aircrack/default.nix     |  8 ++++---
 .../linux/rtl8188eus-aircrack/update.sh       | 21 +++++++++++++++++++
 2 files changed, 26 insertions(+), 3 deletions(-)
 create mode 100755 pkgs/os-specific/linux/rtl8188eus-aircrack/update.sh

diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
index feb2604e0746..54e2efb0fbae 100644
--- a/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
+++ b/pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "rtl8188eus-aircrack";
-  version = "${kernel.version}-unstable-2026-08-18";
+  version = "${kernel.version}-unstable-2026-10-23";
 
   src = fetchFromGitHub {
     owner = "gglluukk";
     repo = "rtl8188eus";
-    rev = "f48878a7a66b1281e6eab0cf2b55e7149510daf2";
-    hash = "sha256-uothRY0G4FFKYDDhzoHTWnlLcuULBNWOz22Bps7yujw=";
+    rev = "2d93b74367ce42a96b8f75df303513d89dd0594b";
+    hash = "sha256-rG+mZZnfGcl9/3t5GgVzowvGgCoPR/moinJGFYAAqwY=";
   };
 
   prePatch = ''
@@ -34,6 +34,8 @@ stdenv.mkDerivation {
     mkdir -p "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "RealTek RTL8188eus WiFi driver with monitor mode & frame injection support";
     homepage = "https://github.com/gglluukk/rtl8188eus";
diff --git a/pkgs/os-specific/linux/rtl8188eus-aircrack/update.sh b/pkgs/os-specific/linux/rtl8188eus-aircrack/update.sh
new file mode 100755
index 000000000000..a40760975cab
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8188eus-aircrack/update.sh
@@ -0,0 +1,21 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+PACKAGE_FILE="./pkgs/os-specific/linux/rtl8188eus-aircrack/default.nix"
+
+if [[ ! -f "$PACKAGE_FILE" ]]; then
+  echo "Error: Expected default.nix"
+  exit 1
+fi
+
+date="$(
+  curl -fsSL ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} \
+    "https://api.github.com/repos/gglluukk/rtl8188eus/commits/HEAD" \
+    | jq -er '.commit.committer.date[:10]'
+)"
+
+nix-update linuxPackages.rtl8188eus-aircrack --version=branch && sed -i -E \
+    "/^[[:space:]]*version = /c\  version = \"\${kernel.version}-unstable-$date\";" \
+    "$PACKAGE_FILE"
