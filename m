From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lichess-bot: add updateScript
Date: Thu, 08 Jan 2026 06:34:57 +0000
Message-ID: <477980.patch.8d3051e0e48b@nixpkgs.nixlore.dev>
In-Reply-To: <477980@nixpkgs.nixlore.dev>
References: <477980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477980/commits/8d3051e0e48bc24bd4062afbb03ea068787d6f1a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 28 +++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index d62441204bec..447202dca3e3 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -3,6 +3,10 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+  writeShellApplication,
+  curl,
+  jq,
+  common-updater-scripts,
 }:
 
 python3Packages.buildPythonApplication {
@@ -50,6 +54,30 @@ python3Packages.buildPythonApplication {
   versionCheckProgramArg = "--disable_auto_logging";
   doInstallCheck = true;
 
+  passthru = {
+    updateScript = lib.getExe (writeShellApplication {
+      name = "lichess-bot-update-script";
+
+      runtimeInputs = [
+        curl
+        jq
+        common-updater-scripts
+      ];
+
+      text = ''
+        commit_msg='^Auto update version to (?<ver>[0-9.]+)$'
+        commit="$(
+          curl -s 'https://api.github.com/repos/lichess-bot-devs/lichess-bot/commits?path=lib/versioning.yml' | \
+          jq -c "map(select(.commit.message | test(\"$commit_msg\"))) | first"
+        )"
+        rev="$(jq -r '.sha' <<< "$commit")"
+        version="$(jq -r ".commit.message | capture(\"$commit_msg\") | .ver" <<< "$commit")"
+
+        update-source-version lichess-bot "$version" --rev="$rev"
+      '';
+    });
+  };
+
   meta = {
     description = "Bridge between lichess.org and bots";
     homepage = "https://github.com/lichess-bot-devs/lichess-bot";
