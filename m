From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferium: fix build with system zstd
Date: Tue, 10 Nov 2026 16:05:05 +0000
Message-ID: <586209.patch.7fac3bcbbbd4@nixpkgs.nixlore.dev>
In-Reply-To: <586209@nixpkgs.nixlore.dev>
References: <586209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586209/commits/7fac3bcbbbd4fadea12d9949e93806e9556aea71
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/ferium/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/ferium/package.nix b/pkgs/by-name/fe/ferium/package.nix
index c5390afec1eb..96424ef4b0a5 100644
--- a/pkgs/by-name/fe/ferium/package.nix
+++ b/pkgs/by-name/fe/ferium/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,7 +26,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Requires an internet connection
   doCheck = false;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ zstd ];
 
   postInstall = ''
     for shell in bash fish zsh; do
