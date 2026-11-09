From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redu: fix build by adding sqlite
Date: Mon, 09 Nov 2026 13:48:18 +0000
Message-ID: <585473.patch.31bb0a146a83@nixpkgs.nixlore.dev>
In-Reply-To: <585473@nixpkgs.nixlore.dev>
References: <585473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585473/commits/31bb0a146a8358146da3d9426861770420621b27
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redu/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redu/package.nix b/pkgs/by-name/re/redu/package.nix
index 42fd2f82c2b5..bf16115eef6a 100644
--- a/pkgs/by-name/re/redu/package.nix
+++ b/pkgs/by-name/re/redu/package.nix
@@ -4,6 +4,7 @@
   nix-update-script,
   rustPlatform,
   restic,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,7 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-g1UylYWQL741PxNBjhVg5pSBd8P4QKPujMWAkXbusRo=";
 
-  buildInputs = [ restic ];
+  buildInputs = [
+    restic
+    sqlite
+  ];
 
   passthru.updateScript = nix-update-script { };
 
