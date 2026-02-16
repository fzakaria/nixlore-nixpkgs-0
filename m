From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blobtools: fix darwin build
Date: Mon, 16 Feb 2026 18:14:37 +0000
Message-ID: <491112.patch.6608a9609f25@nixpkgs.nixlore.dev>
In-Reply-To: <491112@nixpkgs.nixlore.dev>
References: <491112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491112/commits/6608a9609f25bb4512078c58ee49e55878f974c3
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/bl/blobtools/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bl/blobtools/package.nix b/pkgs/by-name/bl/blobtools/package.nix
index 8326de7b9dd6..a7bf7717d918 100644
--- a/pkgs/by-name/bl/blobtools/package.nix
+++ b/pkgs/by-name/bl/blobtools/package.nix
@@ -16,6 +16,11 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail "CC=g++" "CC=c++"
+  '';
+
   installPhase = ''
     runHook preInstall
     install -Dm555 {blobpack,blobunpack} -t $out/bin
