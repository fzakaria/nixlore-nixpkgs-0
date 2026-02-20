From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unifont: add update script
Date: Fri, 20 Feb 2026 04:06:05 +0000
Message-ID: <492352.patch.f18bc77644b9@nixpkgs.nixlore.dev>
In-Reply-To: <492352@nixpkgs.nixlore.dev>
References: <492352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492352/commits/f18bc77644b976469a19ed9c1d8a96e445e9cd34
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifont/package.nix |  2 ++
 pkgs/by-name/un/unifont/update.sh   | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100755 pkgs/by-name/un/unifont/update.sh

diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index 910d12abca5a..222393f16e3e 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = {
     description = "Unicode font for Base Multilingual Plane";
     homepage = "https://unifoundry.com/unifont/";
diff --git a/pkgs/by-name/un/unifont/update.sh b/pkgs/by-name/un/unifont/update.sh
new file mode 100755
index 000000000000..86ab374c8d40
--- /dev/null
+++ b/pkgs/by-name/un/unifont/update.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+latest=$(curl -sL "https://ftp.gnu.org/gnu/unifont/" | grep -oP 'unifont-\K\d+\.\d+\.\d+' | sort -V | tail -1)
+
+update-source-version unifont "$latest" --ignore-same-version --source-key=otf
+update-source-version unifont "$latest" --ignore-same-version --source-key=pcf
+update-source-version unifont "$latest" --ignore-same-version --source-key=bdf
