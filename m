From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scalable-cli: fix build failure
Date: Sun, 08 Nov 2026 11:12:17 +0000
Message-ID: <584904.patch.b4571f048765@nixpkgs.nixlore.dev>
In-Reply-To: <584904@nixpkgs.nixlore.dev>
References: <584904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584904/commits/b4571f048765c1534218196cd0105114c6651f8d
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalable-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sc/scalable-cli/package.nix b/pkgs/by-name/sc/scalable-cli/package.nix
index f9293d2a5f56..3b836244f8f3 100644
--- a/pkgs/by-name/sc/scalable-cli/package.nix
+++ b/pkgs/by-name/sc/scalable-cli/package.nix
@@ -3,6 +3,8 @@
   lib,
   nix-update-script,
   rustPlatform,
+  pkg-config,
+  aws-lc,
   versionCheckHook,
 }:
 
@@ -30,6 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
