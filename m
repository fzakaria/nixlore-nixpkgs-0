From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] goresym: add updateScript
Date: Mon, 24 Nov 2025 23:39:20 +0000
Message-ID: <464747.patch.8dd1f1292ee6@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/8dd1f1292ee64f335f6027abdbea2ab75eecc000
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goresym/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/goresym/package.nix b/pkgs/by-name/go/goresym/package.nix
index 37c812ea53d3..8925f49f3664 100644
--- a/pkgs/by-name/go/goresym/package.nix
+++ b/pkgs/by-name/go/goresym/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   unzip,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -30,6 +31,8 @@ buildGoModule rec {
 
   doCheck = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Go symbol recovery tool";
     mainProgram = "GoReSym";
