From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gyroflow: provide a temporary HOME for the Darwin version check
Date: Tue, 01 Dec 2026 13:33:51 +0000
Message-ID: <596107.patch.26d7cbf848ad@nixpkgs.nixlore.dev>
In-Reply-To: <596107@nixpkgs.nixlore.dev>
References: <596107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596107/commits/26d7cbf848ad4b09a2e795ed83b0b05b9729d630
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/gy/gyroflow/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index 46b06b2a9dea..1b1e9ab50daf 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -152,6 +152,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
+  versionCheckKeepEnvironment = lib.optionalString stdenv.hostPlatform.isDarwin "HOME";
+  # On Darwin, --version initializes settings and needs a home directory.
+  preVersionCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export HOME="$TMPDIR"
+  '';
   doInstallCheck = true;
 
   postInstall =
