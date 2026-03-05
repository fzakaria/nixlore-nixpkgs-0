From: "Hanabel M." <hanabel.mengistu@circleci.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] chunk-cli: fix unpack for tarball with no top-level directory
Date: Thu, 05 Mar 2026 16:48:30 +0000
Message-ID: <496937.patch.1d2e0a918d51@nixpkgs.nixlore.dev>
In-Reply-To: <496937@nixpkgs.nixlore.dev>
References: <496937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496937/commits/1d2e0a918d510e68f663cbd66b41df206dd88b7e
X-GitHub-Login: hanabel1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made-with: Cursor
---
 pkgs/by-name/ch/chunk-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ch/chunk-cli/package.nix b/pkgs/by-name/ch/chunk-cli/package.nix
index f69f7e757a67..1310d89c75a9 100644
--- a/pkgs/by-name/ch/chunk-cli/package.nix
+++ b/pkgs/by-name/ch/chunk-cli/package.nix
@@ -41,6 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  # Tarball has no top-level directory (single binary), so extract into one
+  unpackCmd = "mkdir -p chunk-cli && tar xf $curSrc -C chunk-cli";
+  sourceRoot = "chunk-cli";
+
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
