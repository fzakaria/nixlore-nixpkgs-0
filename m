From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: fix build on aarch64-darwin
Date: Tue, 19 May 2026 03:49:06 +0000
Message-ID: <521802.patch.ef238dd51d72@nixpkgs.nixlore.dev>
In-Reply-To: <521802@nixpkgs.nixlore.dev>
References: <521802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521802/commits/ef238dd51d729d463fd71f73963533e699175f3b
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #518999

Co-authored-by: Codex <noreply@openai.com>
---
 pkgs/by-name/op/openroad/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
index 295af9848ab8..615e6821e655 100644
--- a/pkgs/by-name/op/openroad/package.nix
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -161,6 +161,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ yosys ]}" ];
 
+  # The automatic Qt wrapper scan segfaults on Darwin; wrap executables explicitly.
+  dontWrapQtApps = stdenv.hostPlatform.isDarwin;
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    wrapQtApp "$out/bin/sta"
+    wrapQtApp "$out/bin/openroad"
+  '';
+
   # Some tests are unstable on Darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
