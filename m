From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] miraclecast: add updateScript
Date: Tue, 10 Nov 2026 22:56:09 +0000
Message-ID: <586446.patch.ae4816b9ef2a@nixpkgs.nixlore.dev>
In-Reply-To: <586446@nixpkgs.nixlore.dev>
References: <586446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586446/commits/ae4816b9ef2a4e4aa591f10b9b351164cdd377e0
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is <version>-unstable-<date> and src is pinned by rev, so the generic rewriter only changes the version and the source hash stays equal (bot reason hashes-equal). nix-update with --version=branch moves to the newest commit. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/by-name/mi/miraclecast/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mi/miraclecast/package.nix b/pkgs/by-name/mi/miraclecast/package.nix
index 5957ab85ff4d..0d1f254f80a0 100644
--- a/pkgs/by-name/mi/miraclecast/package.nix
+++ b/pkgs/by-name/mi/miraclecast/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   stdenv,
 
   # nativeBuildInputs
@@ -109,6 +110,10 @@ stdenv.mkDerivation {
       --suffix PATH : ${lib.makeBinPath [ wpa_supplicant ]}
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     description = "Connect external monitors to your system via Wifi-Display specification also known as Miracast";
     homepage = "https://github.com/albfan/miraclecast";
