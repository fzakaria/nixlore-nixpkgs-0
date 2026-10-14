From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/56] fluxer-admin: fix main program
Date: Wed, 14 Oct 2026 17:10:42 +0000
Message-ID: <574069.patch.a4ce306a70cf@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/a4ce306a70cf5b346d1c22f7012aae2c47b5fbba
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/admin.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/admin.nix b/pkgs/servers/web-apps/fluxer/admin.nix
index e18b2999ed96..842632583fe1 100644
--- a/pkgs/servers/web-apps/fluxer/admin.nix
+++ b/pkgs/servers/web-apps/fluxer/admin.nix
@@ -19,10 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    cacert
     tailwindcss_4
   ];
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   cargoLock.lockFile = "${finalAttrs.src}/Cargo.lock";
 
   buildAndTestSubdir = "fluxer_admin";
@@ -41,6 +44,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Only;
     homepage = "https://github.com/fluxerapp/fluxer";
     maintainers = [ lib.maintainers.strangeglyph ];
-    mainProgram = "fluxer-admin";
+    mainProgram = "fluxer_admin";
   };
 })
