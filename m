From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] termbg: add updateScript
Date: Wed, 10 Sep 2025 12:52:02 +0000
Message-ID: <441760.patch.648795bd6b4b@nixpkgs.nixlore.dev>
In-Reply-To: <441760@nixpkgs.nixlore.dev>
References: <441760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441760/commits/648795bd6b4b7c69ea5c7f145d5c1c8fa746416d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termbg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/termbg/package.nix b/pkgs/by-name/te/termbg/package.nix
index c0a45c888e57..1278c80e057d 100644
--- a/pkgs/by-name/te/termbg/package.nix
+++ b/pkgs/by-name/te/termbg/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,6 +24,10 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--generate-lockfile" ];
+  };
+
   meta = {
     description = "Program for terminal background color detection";
     homepage = "https://github.com/dalance/termbg";
