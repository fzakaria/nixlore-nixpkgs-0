From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] redoflacs: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:47 +0000
Message-ID: <600698.patch.54d2c24e0858@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/54d2c24e0858a1fd4fd81a0ed6915a4aab7147c3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redoflacs/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/redoflacs/package.nix b/pkgs/by-name/re/redoflacs/package.nix
index c241bc75d670..ca0c3eb5f7d7 100644
--- a/pkgs/by-name/re/redoflacs/package.nix
+++ b/pkgs/by-name/re/redoflacs/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   installShellFiles,
   flac,
@@ -21,11 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
   ];
 
+  # Shebang of the wrapped redoflacs
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
