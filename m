From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] eternal-terminal: add versionCheckHook
Date: Sun, 02 Aug 2026 15:45:54 +0000
Message-ID: <548459.patch.5e94baef8424@nixpkgs.nixlore.dev>
In-Reply-To: <548459@nixpkgs.nixlore.dev>
References: <548459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548459/commits/5e94baef8424718ed4addccae07629a83b4bd382
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/eternal-terminal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index 399483fe5e6e..c88cdba172b7 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -9,6 +9,7 @@
   protobuf,
   zlib,
   catch2,
+  versionCheckHook
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -50,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   doCheck = true;
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Remote shell that automatically reconnects without interrupting the session";
