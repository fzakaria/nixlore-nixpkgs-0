From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] anewer: add versionCheckHook
Date: Sun, 23 Aug 2026 12:31:48 +0000
Message-ID: <555730.patch.0ef53fe9913b@nixpkgs.nixlore.dev>
In-Reply-To: <555730@nixpkgs.nixlore.dev>
References: <555730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555730/commits/0ef53fe9913b88e1140135b58ff04529219c97ef
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anewer/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/an/anewer/package.nix b/pkgs/by-name/an/anewer/package.nix
index 1770508933d7..219373d5b171 100644
--- a/pkgs/by-name/an/anewer/package.nix
+++ b/pkgs/by-name/an/anewer/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ojgm5LTOOhnGS7tUD1UUktviivp68u0c06gIJNhEO1E=";
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Append lines from stdin to a file if they don't already exist in the file";
     mainProgram = "anewer";
