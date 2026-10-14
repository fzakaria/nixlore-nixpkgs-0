From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starship: install shell integration templates
Date: Wed, 14 Oct 2026 19:24:58 +0000
Message-ID: <574115.patch.a339999c89d6@nixpkgs.nixlore.dev>
In-Reply-To: <574115@nixpkgs.nixlore.dev>
References: <574115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574115/commits/a339999c89d67f3b5728acbb5296e78defc51aa2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Expose the init templates from the patched package source so consumers
can prepare shell integration without executing a target binary. Keep
the executable placeholder for consumers that wrap Starship.
---
 pkgs/by-name/st/starship/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/st/starship/package.nix b/pkgs/by-name/st/starship/package.nix
index f9696fd123c4..c2569cb45a72 100644
--- a/pkgs/by-name/st/starship/package.nix
+++ b/pkgs/by-name/st/starship/package.nix
@@ -31,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.TZDIR = "${tzdata}/share/zoneinfo";
 
   postInstall = ''
+    integrationdir=$out/share/starship/shell-integration
+    mkdir -p "$integrationdir"
+    for shell in bash zsh fish nu; do
+      install -m644 "src/init/starship.$shell" "$integrationdir/starship.$shell.in"
+    done
+
     presetdir=$out/share/starship/presets/
     mkdir -p $presetdir
     cp docs/public/presets/toml/*.toml $presetdir
@@ -57,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   passthru = {
+    shellIntegration = "${finalAttrs.finalPackage}/share/starship/shell-integration";
     jsonschema = {
       config = "${finalAttrs.finalPackage}/share/starship/config-schema.json";
     };
