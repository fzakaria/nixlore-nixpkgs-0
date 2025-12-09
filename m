From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rust-script: add versionCheckHook
Date: Tue, 09 Dec 2025 23:23:32 +0000
Message-ID: <469442.patch.83b8cb602aae@nixpkgs.nixlore.dev>
In-Reply-To: <469442@nixpkgs.nixlore.dev>
References: <469442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469442/commits/83b8cb602aae0ffd00c549bae7c9b0d20992d7e2
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-script/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ru/rust-script/package.nix b/pkgs/by-name/ru/rust-script/package.nix
index 4e3009708e9d..3e4840439fae 100644
--- a/pkgs/by-name/ru/rust-script/package.nix
+++ b/pkgs/by-name/ru/rust-script/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkgs,
   nix-update-script,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -28,6 +29,10 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
   # tests require network access
   doCheck = false;
 
