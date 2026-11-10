From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popcorn-cli: fix build with system zstd
Date: Tue, 10 Nov 2026 16:00:41 +0000
Message-ID: <586205.patch.c318980c4eae@nixpkgs.nixlore.dev>
In-Reply-To: <586205@nixpkgs.nixlore.dev>
References: <586205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586205/commits/c318980c4eaefccf932c28c06b1e68afbf78075d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popcorn-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/popcorn-cli/package.nix b/pkgs/by-name/po/popcorn-cli/package.nix
index dfab75b53add..7948b69aedd1 100644
--- a/pkgs/by-name/po/popcorn-cli/package.nix
+++ b/pkgs/by-name/po/popcorn-cli/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -21,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-hVmsLNBZLXP6fqc30Q6ZAVYlLTIJKWujNStuEPFDeYk=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   env.CLI_VERSION = finalAttrs.version;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
