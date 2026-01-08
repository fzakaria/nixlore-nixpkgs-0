From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lichess-bot: add versionCheckHook
Date: Thu, 08 Jan 2026 06:34:56 +0000
Message-ID: <477980.patch.fe08782fcac2@nixpkgs.nixlore.dev>
In-Reply-To: <477980@nixpkgs.nixlore.dev>
References: <477980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477980/commits/fe08782fcac26e7db7283c2442d60f07a04a32cd
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
index 4f0326d14a03..d62441204bec 100644
--- a/pkgs/by-name/li/lichess-bot/package.nix
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication {
@@ -43,6 +44,12 @@ python3Packages.buildPythonApplication {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--disable_auto_logging";
+  doInstallCheck = true;
+
   meta = {
     description = "Bridge between lichess.org and bots";
     homepage = "https://github.com/lichess-bot-devs/lichess-bot";
