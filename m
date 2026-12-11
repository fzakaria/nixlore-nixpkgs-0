From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] dasht: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:26:51 +0000
Message-ID: <600701.patch.0c0ef2caa0dc@nixpkgs.nixlore.dev>
In-Reply-To: <600701@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701/commits/0c0ef2caa0dc2374394e59a31da37b6e42e4a350
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dasht/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/da/dasht/package.nix b/pkgs/by-name/da/dasht/package.nix
index a40c25b85b2f..037b4f091fd8 100644
--- a/pkgs/by-name/da/dasht/package.nix
+++ b/pkgs/by-name/da/dasht/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   makeWrapper,
   installShellFiles,
   coreutils,
@@ -37,11 +38,17 @@ stdenv.mkDerivation rec {
     (placeholder "out")
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
   ];
 
+  # Shebangs of the dasht scripts
+  buildInputs = [ bashNonInteractive ];
+
   installPhase = ''
     runHook preInstall
 
