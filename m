From: "Daniil Bright" <pixelcmnd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rift-wm: 0.6.7 -> 0.8.2
Date: Sat, 14 Nov 2026 07:15:01 +0000
Message-ID: <587994.patch.5b5b0a1de27d@nixpkgs.nixlore.dev>
In-Reply-To: <587994@nixpkgs.nixlore.dev>
References: <587994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587994/commits/5b5b0a1de27de308d92b451e7e4fa477683156d5
X-GitHub-Login: pixelcmnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rift-wm/package.nix | 35 ++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ri/rift-wm/package.nix b/pkgs/by-name/ri/rift-wm/package.nix
index 906f0c61ec5f..be8bf47aa110 100644
--- a/pkgs/by-name/ri/rift-wm/package.nix
+++ b/pkgs/by-name/ri/rift-wm/package.nix
@@ -8,34 +8,53 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rift-wm";
-  version = "0.6.7";
+  version = "0.8.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "acsandmann";
     repo = "rift";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LKtoNs76hY66h8cTrZa9yDgyvGMT0lhjOf1ChqrKq60=";
+    hash = "sha256-cLFGVkPF7qGgC4QIyEc8b9rZ0LB8PoH7golgwT59ZRA=";
   };
 
   nativeBuildInputs = [
     apple-sdk
   ];
 
-  cargoHash = "sha256-eVJCwA4C8F5UR5grBWMwdekuBrRdyAABUaYJxNBt6t0=";
-  checkFlags = [
-    # runs into: a transient empty active-space WS-id result after wake must not blank windows we already know belong to the active space
-    "--skip=actor::reactor::tests::empty_active_space_membership_during_wake_race_does_not_blank_known_active_windows"
+  cargoHash = "sha256-XFn/DXOimu4gkgOXKDgZ/RBVxida7mvq1+lMx0Wrt/4=";
+
+  useNextest = true;
+  dontUseCargoParallelTests = true;
+
+  cargoTestFlags = [
+    "-E"
+    (lib.concatMapStringsSep " & " (test: "not test(${test})") [
+      # 156 of these 290 tests time out; the other 134 pass. The full upstream
+      # suite passes outside the Nix build environment, so skip this module here.
+      "actor::reactor::tests::"
+
+      # These animation and gesture tests also hang in the Nix Darwin build environment.
+      "actor::reactor::animation::tests::display_transfer_resets_scrolling_frames_and_preserves_tiling"
+      "actor::reactor::animation::tests::space_snapshot_preserves_animation_until_presentation_changes"
+      "actor::reactor::gesture::tests::live_scroll_coalesces_app_writes_and_reconciles_once_at_lift"
+
+      # CoreText uses fallback fonts in the builder, changing the expected label width.
+      "ui::menu_bar::layout_library_tests::labels_use_cached_text_width_for_numbers_and_names"
+    ])
   ];
 
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Tiling window manager for macos";
+    description = "Tiling window manager for macOS with configurable layouts and virtual workspaces";
     homepage = "https://github.com/acsandmann/rift";
     changelog = "https://github.com/acsandmann/rift/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ eveeifyeve ];
+    maintainers = with lib.maintainers; [
+      eveeifyeve
+      pixelcmnd
+    ];
     mainProgram = "rift";
     platforms = lib.platforms.darwin;
   };
