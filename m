From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] pomodoro: use writableTmpDirAsHomeHook, unbreak
Date: Thu, 05 Nov 2026 08:13:55 +0000
Message-ID: <583510.patch.e8009eb98451@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/e8009eb984515072cff245ece669557e2516273b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomodoro/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
index 7ff41cedd895..42a894962c9a 100644
--- a/pkgs/by-name/po/pomodoro/package.nix
+++ b/pkgs/by-name/po/pomodoro/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   rustPlatform,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage {
@@ -18,13 +19,13 @@ rustPlatform.buildRustPackage {
 
   cargoHash = "sha256-oXOf9G0BMSbFFAsmRaAZzaquFva1i1gJ4ISqJkqSx4k=";
 
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+
   meta = {
     description = "Simple CLI pomodoro timer using desktop notifications written in Rust";
     homepage = "https://github.com/SanderJSA/Pomodoro";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ annaaurora ];
-    # error: redefinition of module 'ObjectiveC'
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "pomodoro";
   };
 }
