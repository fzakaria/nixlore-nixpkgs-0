From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: fix build in darwin sandbox
Date: Tue, 03 Feb 2026 01:21:45 +0000
Message-ID: <486453.patch.b093fe189753@nixpkgs.nixlore.dev>
In-Reply-To: <486453@nixpkgs.nixlore.dev>
References: <486453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486453/commits/b093fe18975351e86656cfc32780642c6d62bc57
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versionCheckHook clears the environment, so gopls fails to create
its cache directory as it defaults to a read-only dir. Pass TMPDIR to
fix.

See https://github.com/NixOS/nixpkgs/issues/473777
---
 pkgs/by-name/go/gopls/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/gopls/package.nix b/pkgs/by-name/go/gopls/package.nix
index 52a0b10e9ec8..2e7979f6822c 100644
--- a/pkgs/by-name/go/gopls/package.nix
+++ b/pkgs/by-name/go/gopls/package.nix
@@ -36,6 +36,7 @@ buildGoLatestModule (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = [ "TMPDIR" ];
   versionCheckProgramArg = "version";
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=gopls/(.*)" ]; };
