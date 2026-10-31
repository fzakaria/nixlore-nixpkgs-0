From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/42] pomodoro: set CLANG_MODULE_CACHE_PATH for the darwin sandbox, unbreak
Date: Sat, 31 Oct 2026 23:29:27 +0000
Message-ID: <581583.patch.e688f88e8471@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/e688f88e8471d15327d11a16864238862bfa5de7
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pomodoro/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/pomodoro/package.nix b/pkgs/by-name/po/pomodoro/package.nix
index 7ff41cedd895..3251891ce631 100644
--- a/pkgs/by-name/po/pomodoro/package.nix
+++ b/pkgs/by-name/po/pomodoro/package.nix
@@ -16,6 +16,11 @@ rustPlatform.buildRustPackage {
     sha256 = "sha256-ZA1q1YVJcdSUF9NTikyT3vrRnqbsu5plzRI2gMu+qnQ=";
   };
 
+  preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export CLANG_MODULE_CACHE_PATH="$TMPDIR/clang-module-cache"
+    mkdir -p "$CLANG_MODULE_CACHE_PATH"
+  '';
+
   cargoHash = "sha256-oXOf9G0BMSbFFAsmRaAZzaquFva1i1gJ4ISqJkqSx4k=";
 
   meta = {
@@ -23,8 +28,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/SanderJSA/Pomodoro";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ annaaurora ];
-    # error: redefinition of module 'ObjectiveC'
-    broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "pomodoro";
   };
 }
