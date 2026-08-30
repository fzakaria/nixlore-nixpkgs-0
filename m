From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h: modernize
Date: Sun, 30 Aug 2026 18:50:52 +0000
Message-ID: <558132.patch.d6d30fa46261@nixpkgs.nixlore.dev>
In-Reply-To: <558132@nixpkgs.nixlore.dev>
References: <558132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558132/commits/d6d30fa462615dfbc6ba21033cb7aa2b38b3544c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/h/h/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/h/h/package.nix b/pkgs/by-name/h/h/package.nix
index e4b75325face..ccc5792f5890 100644
--- a/pkgs/by-name/h/h/package.nix
+++ b/pkgs/by-name/h/h/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  installShellFiles,
   ruby,
 }:
 
@@ -9,19 +10,27 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "h";
   version = "1.1.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "zimbatm";
     repo = "h";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Iv+BqM6AF7wD5yyFSvA5pkG2yfQrNp6aBFV1OCUom5c=";
   };
 
+  nativeBuildInputs = [ installShellFiles ];
+
   buildInputs = [ ruby ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp h $out/bin/h
-    cp up $out/bin/up
+    runHook preInstall
+
+    installBin h
+    installBin up
+
+    runHook postInstall
   '';
 
   meta = {
@@ -29,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/zimbatm/h";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.zimbatm ];
+    mainProgram = "h";
   };
 })
