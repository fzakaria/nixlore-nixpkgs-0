From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teamspeak6-client: fix update script, apply shellcheck
Date: Tue, 09 Dec 2025 22:39:30 +0000
Message-ID: <469432.patch.503d559310bd@nixpkgs.nixlore.dev>
In-Reply-To: <469432@nixpkgs.nixlore.dev>
References: <469432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469432/commits/503d559310bd484ac7032d80fc0e1c0049b852e2
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamspeak6-client/package.nix | 2 +-
 pkgs/by-name/te/teamspeak6-client/update.sh   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 274a3dfc3280..e6fd7a3a62ab 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -114,7 +114,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  updateScript = ./update.sh;
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "TeamSpeak voice communication tool (beta version)";
diff --git a/pkgs/by-name/te/teamspeak6-client/update.sh b/pkgs/by-name/te/teamspeak6-client/update.sh
index 42cab86f9373..c163dfa09648 100755
--- a/pkgs/by-name/te/teamspeak6-client/update.sh
+++ b/pkgs/by-name/te/teamspeak6-client/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update
+#!nix-shell --pure -i bash -p bash curl cacert ripgrep nix nix-update git
 set -euo pipefail
 
 latest_version=$(
@@ -18,4 +18,4 @@ if [[ "$latest_version" == "$current_version" ]]; then
     exit 0
 fi
 
-nix-update teamspeak6-client --version $latest_version
+nix-update teamspeak6-client --version "$latest_version"
