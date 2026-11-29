From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdo: minor refactor; add ulysseszhan to maintainers
Date: Sun, 29 Nov 2026 08:42:25 +0000
Message-ID: <594947.patch.b737917e5eb6@nixpkgs.nixlore.dev>
In-Reply-To: <594947@nixpkgs.nixlore.dev>
References: <594947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594947/commits/b737917e5eb6bbb87ca98386e0e88f6834b96459
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/xd/xdo/package.nix | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdo/package.nix b/pkgs/by-name/xd/xdo/package.nix
index ac3ca72065ff..e7ee7764ff07 100644
--- a/pkgs/by-name/xd/xdo/package.nix
+++ b/pkgs/by-name/xd/xdo/package.nix
@@ -5,6 +5,8 @@
   libxcb,
   libxcb-util,
   libxcb-wm,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,10 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "baskerville";
     repo = "xdo";
-    rev = finalAttrs.version;
-    sha256 = "1h3jrygcjjbavdbkpx2hscsf0yf97gk487lzjdlvymd7dxdv9hy9";
+    tag = finalAttrs.version;
+    hash = "sha256-ycO0W2+nVb9pk58eROY7yXngNNNQ9DtX22pJyZ7PcsA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   makeFlags = [ "PREFIX=$(out)" ];
 
   buildInputs = [
@@ -26,10 +31,19 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb-util
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Small X utility to perform elementary actions on windows";
     homepage = "https://github.com/baskerville/xdo";
-    maintainers = with lib.maintainers; [ meisternu ];
+    maintainers = with lib.maintainers; [
+      meisternu
+      ulysseszhan
+    ];
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
     mainProgram = "xdo";
