From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hurl: add updateScript
Date: Tue, 04 Nov 2025 16:03:31 +0000
Message-ID: <458514.patch.07dae33bbda0@nixpkgs.nixlore.dev>
In-Reply-To: <458514@nixpkgs.nixlore.dev>
References: <458514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458514/commits/07dae33bbda0339e0c08b6c80cd2ffd1a8e8a3f4
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hurl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
index a4e4f73b97a9..9c3c9a701f9d 100644
--- a/pkgs/by-name/hu/hurl/package.nix
+++ b/pkgs/by-name/hu/hurl/package.nix
@@ -8,6 +8,7 @@
   openssl,
   curl,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -52,6 +53,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh completions/_hurlfmt
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command line tool that performs HTTP requests defined in a simple plain text format";
     homepage = "https://hurl.dev/";
