From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] version-cli: clean up man page installation
Date: Thu, 02 Oct 2025 12:02:04 +0000
Message-ID: <447980.patch.ff22aaddd308@nixpkgs.nixlore.dev>
In-Reply-To: <447980@nixpkgs.nixlore.dev>
References: <447980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447980/commits/ff22aaddd3084271cecd1329eb058cca6380aeb6
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/version-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/version-cli/package.nix b/pkgs/by-name/ve/version-cli/package.nix
index 7e285c6b8ad1..cf6b9cb0d1fa 100644
--- a/pkgs/by-name/ve/version-cli/package.nix
+++ b/pkgs/by-name/ve/version-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  installShellFiles,
 }:
 buildGoModule rec {
   pname = "version-cli";
@@ -16,9 +17,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-TGrtVY1ut76K2J/dpt3OvuXaOkAAnxFTYVl1aTii+AI=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   postInstall = ''
-    mkdir -p $out/share/man/man1
-    install -Dm644 man/version.1 $out/share/man/man1/version.1
+    installManPage man/version.1
   '';
 
   meta = {
