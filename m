From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crcpp: add updateScript
Date: Mon, 16 Nov 2026 15:47:26 +0000
Message-ID: <589070.patch.36ce7d64f9c7@nixpkgs.nixlore.dev>
In-Reply-To: <589070@nixpkgs.nixlore.dev>
References: <589070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589070/commits/36ce7d64f9c7af5792c48614d6ceeb0c0ccdd8be
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-fable-5-2)
---
 pkgs/by-name/cr/crcpp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/cr/crcpp/package.nix b/pkgs/by-name/cr/crcpp/package.nix
index 69c71d7eee27..22a0d805f763 100644
--- a/pkgs/by-name/cr/crcpp/package.nix
+++ b/pkgs/by-name/cr/crcpp/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,6 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "release-(.*)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/d-bahr/CRCpp";
     changelog = "https://github.com/d-bahr/CRCpp/releases/tag/release-${finalAttrs.version}";
