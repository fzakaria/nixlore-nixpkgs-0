From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] harper-desktop: permit the bundle verifier in the Darwin sandbox
Date: Fri, 16 Oct 2026 21:18:49 +0000
Message-ID: <574988.patch.953e22444483@nixpkgs.nixlore.dev>
In-Reply-To: <574988@nixpkgs.nixlore.dev>
References: <574988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574988/commits/953e224444831fdb5c51e73c76082f6f1ead98e9
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ha/harper-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 4be9ff4b332b..960487f82cb5 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -38,6 +38,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   # stable macOS Accessibility permissions.
   dontFixup = true;
 
+  # Apple's verifier is required to check the complete signed app bundle.
+  sandboxProfile = ''
+    (allow file-read* process-exec (literal "/usr/bin/codesign"))
+  '';
+
   nativeInstallCheckInputs = [ re-plistbuddy ];
   doInstallCheck = true;
   installCheckPhase = ''
