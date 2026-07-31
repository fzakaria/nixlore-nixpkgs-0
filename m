From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] music-assistant: check that airplay-cli is in sync
Date: Fri, 31 Jul 2026 10:02:35 +0000
Message-ID: <547702.patch.b06325cdab03@nixpkgs.nixlore.dev>
In-Reply-To: <547702@nixpkgs.nixlore.dev>
References: <547702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547702/commits/b06325cdab03d16981b433eced53fe2b15ad98b8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 45c6efd27e1f..aa02b5147044 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  airplay-cli,
   python3Packages,
   fetchFromGitHub,
   ffmpeg_7-headless,
@@ -140,6 +141,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       echo "Found binaries that should be replaced with packages built from source: $found_bins"
       exit 2
     fi
+
+    airplay_cli_version=$(grep -oP 'CLIAIRPLAY_VERSION=v\K[0-9]+\.[0-9]+\.[0-9]+' Dockerfile)
+    if [[ $airplay_cli_version != ${airplay-cli.version} ]]; then
+      echo "Our airplay-cli version ${airplay-cli.version} is not matching upstream $airplay_cli_version, please update it!"
+      exit 5
+    fi
   '';
 
   build-system = with pythonPackages; [
