From: "jk" <47693+sectore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timr-tui: 1.11.1 -> 1.12.0
Date: Thu, 22 Oct 2026 11:08:26 +0000
Message-ID: <577284.patch.f8bde10b04fd@nixpkgs.nixlore.dev>
In-Reply-To: <577284@nixpkgs.nixlore.dev>
References: <577284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577284/commits/f8bde10b04fde79eedf2181ca54cbbbee95c0776
X-GitHub-Login: sectore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/timr-tui/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ti/timr-tui/package.nix b/pkgs/by-name/ti/timr-tui/package.nix
index a273428d2b4e..67b4a00d0298 100644
--- a/pkgs/by-name/ti/timr-tui/package.nix
+++ b/pkgs/by-name/ti/timr-tui/package.nix
@@ -10,23 +10,23 @@
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
-  enableSound ? false,
+  enableSound ? true,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "timr-tui";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "sectore";
     repo = "timr-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZudyEkYAwVQ7Q61B7ElkwHBs9V36+aTOGgA+Rvr/F7Q=";
+    hash = "sha256-01Agrh8A15ykdaws2hYJDma8zNG91HXu77tCEc1wx6Q=";
   };
 
-  cargoHash = "sha256-1fGcVNjPs4UER9QVraUDX0twlm5hrbg7rzL7RjYZTEo=";
+  cargoHash = "sha256-d/lp5hxWjTCq2gTwsBWowC1+ntoctLyTDdi9hhdBcIM=";
 
-  # Enable upstream "sound" feature when requested
-  buildFeatures = lib.optionals enableSound [ "sound" ];
+  # `sound` is a default feature since v1.12.0
+  buildNoDefaultFeatures = !enableSound;
 
   nativeBuildInputs = lib.optionals (enableSound && stdenv.hostPlatform.isLinux) [ pkg-config ];
 
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "TUI to organize your time: Pomodoro, Countdown, Timer, Event";
+    description = "TUI to organize your time: Pomodoro, Tabata, Countdown, Timer, Event";
     homepage = "https://github.com/sectore/timr-tui";
     changelog = "https://github.com/sectore/timr-tui/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
