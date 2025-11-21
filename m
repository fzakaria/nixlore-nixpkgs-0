From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prl-tools: 26.1.1-57288 -> 26.1.2-57293
Date: Fri, 21 Nov 2025 07:56:22 +0000
Message-ID: <463676.patch.318b4a071673@nixpkgs.nixlore.dev>
In-Reply-To: <463676@nixpkgs.nixlore.dev>
References: <463676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463676/commits/318b4a071673f6b15d43de1d21e4ecf7d0e46e82
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prl-tools/package.nix | 4 ++--
 pkgs/by-name/pr/prl-tools/update.sh   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 7c78f14257bb..49bb154dd71c 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prl-tools";
-  version = "26.1.1-57288";
+  version = "26.1.2-57293";
 
   # We download the full distribution to extract prl-tools-lin.iso from
   # => ${dmg}/Parallels\ Desktop.app/Contents/Resources/Tools/prl-tools-lin.iso
   src = fetchurl {
     url = "https://download.parallels.com/desktop/v${lib.versions.major finalAttrs.version}/${finalAttrs.version}/ParallelsDesktop-${finalAttrs.version}.dmg";
-    hash = "sha256-11IyKI2oOffzSPTB65XksZI3PD9W2+0SPZIfpb0RLuU=";
+    hash = "sha256-0sL6uKYw/D7gYYZyAWkxcP/KbJ1rBnlXIKYDu6MlTLQ=";
   };
 
   hardeningDisable = [
diff --git a/pkgs/by-name/pr/prl-tools/update.sh b/pkgs/by-name/pr/prl-tools/update.sh
index cd2a9ff22b57..ba2cae4e952b 100755
--- a/pkgs/by-name/pr/prl-tools/update.sh
+++ b/pkgs/by-name/pr/prl-tools/update.sh
@@ -4,7 +4,7 @@
 set -eu -o pipefail
 
 nixpkgs="$(git rev-parse --show-toplevel)"
-path="$nixpkgs/pkgs/by-name/pr/prl-tools/default.nix"
+path="$nixpkgs/pkgs/by-name/pr/prl-tools/package.nix"
 
 # Currently this script only supports Parallels 26
 # Please change the knowledge base url after each major release
