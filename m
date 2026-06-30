From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] late-cli: add versionCheckHook and updateScript
Date: Tue, 30 Jun 2026 13:50:50 +0000
Message-ID: <537068.patch.8b4d628538bb@nixpkgs.nixlore.dev>
In-Reply-To: <537068@nixpkgs.nixlore.dev>
References: <537068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537068/commits/8b4d628538bb595af9b5fa8f4ae2714644663967
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/late-cli/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/late-cli/package.nix b/pkgs/by-name/la/late-cli/package.nix
index 2fcc181e4fda..d9c42cb9d683 100644
--- a/pkgs/by-name/la/late-cli/package.nix
+++ b/pkgs/by-name/la/late-cli/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  versionCheckHook,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "late-cli";
@@ -23,10 +25,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--bin=late"
   ];
 
+  env.LATE_CLI_VERSION = finalAttrs.version;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex"
+      "^v([0-9.]+)-cli$"
+    ];
+  };
+
   meta = {
     description = "Companion CLI for late.sh";
     longDescription = ''
-      late-cli is a companion CLI for late.sh, a cozy terminal cloubhouse for developers.
+      late-cli is a companion CLI for late.sh, a cozy terminal clubhouse for developers.
       It provides local audio playback, paired controls, and visualizer sync.
     '';
     homepage = "https://late.sh";
