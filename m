From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] repak: fix build with sys libs, modernize
Date: Sun, 08 Nov 2026 21:26:06 +0000
Message-ID: <585126.patch.d9d761e5a752@nixpkgs.nixlore.dev>
In-Reply-To: <585126@nixpkgs.nixlore.dev>
References: <585126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585126/commits/d9d761e5a75206ca7b942b9350251a19586c7411
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/re/repak/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/repak/package.nix b/pkgs/by-name/re/repak/package.nix
index 2de2271a0e8d..03d95fc1b786 100644
--- a/pkgs/by-name/re/repak/package.nix
+++ b/pkgs/by-name/re/repak/package.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  zstd,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -9,6 +12,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "repak";
   version = "0.2.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "trumank";
     repo = "repak";
@@ -18,16 +23,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1jpjVQ+EiDUnGaTwDHMpLwLA/CkVGdZ+iLiWEkEpAwg=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   checkFlags = [
     "--skip=test::test_oodle"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Unreal Engine .pak file library and CLI in rust";
     homepage = "https://github.com/trumank/repak";
-    changelog = "https://github.com/trumank/repak/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/trumank/repak/releases/tag/${finalAttrs.src.tag}";
     license = with lib.licenses; [
       mit
       asl20
