From: "Sajith15" <kpsajith2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd: remove xtask build tool from package output
Date: Wed, 10 Jun 2026 13:23:09 +0000
Message-ID: <530358.patch.74f5fb0bc9e4@nixpkgs.nixlore.dev>
In-Reply-To: <530358@nixpkgs.nixlore.dev>
References: <530358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530358/commits/74f5fb0bc9e4c4cee31e436bbde785e600350809
X-GitHub-Login: Sajith15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sd crate is a Cargo workspace with members sd, sd-cli, and xtask.
The xtask crate is an internal build utility that serves no purpose at
runtime. Remove it from the installed output.

Fixes #512682
---
 pkgs/by-name/sd/sd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
index 4fa27641f1f0..1181e51e9be6 100644
--- a/pkgs/by-name/sd/sd/package.nix
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
+    rm $out/bin/xtask
+
     installManPage gen/sd.1
 
     installShellCompletion gen/completions/sd.{bash,fish}
