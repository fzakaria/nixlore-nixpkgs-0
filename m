From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.viser: disable all tests/e2e
Date: Wed, 29 Apr 2026 23:00:01 +0000
Message-ID: <514883.patch.82d51aae65a5@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/82d51aae65a54e52689e48ee1b78fa303aa80baa
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/viser/default.nix          | 51 ++-----------------
 1 file changed, 4 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index f1c08c11d063..1c8b1b9a2c76 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -152,59 +152,16 @@ buildPythonPackage (finalAttrs: {
     PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = true;
   };
 
-  # flaky tests
+  disabledTestPaths = [
+    # too many flaky tests
+    "tests/e2e"
+  ];
   disabledTests = [
-    # AssertionError: Locator expected to be hidden
-    "test_fuzzy_search_filters_commands[chromium]"
-    "test_form_dirty_shows_on_sender[chromium]"
-
-    # AssertionError: Locator expected to be visible
-    "test_modal_renders_with_content[chromium]"
-    "test_rgb_color_picker_renders[chromium]"
-    "test_rgb_server_update[chromium]"
-    "test_rgba_color_picker_renders[chromium]"
-    "test_vector2_renders[chromium]"
-    "test_vector2_initial_values[chromium]"
-    "test_vector3_renders[chromium]"
-    "test_vector3_server_update[chromium]"
-    "test_slider_renders[chromium]"
-    "test_text_input_renders_with_value[chromium]"
-    "test_number_input_renders[chromium]"
-    "test_dropdown_renders[chromium]"
-    "test_dropdown_with_initial_value[chromium]"
-    "test_markdown_renders[chromium]"
-    "test_folder_renders_and_contains_children[chromium]"
-    "test_folder_collapse_toggle[chromium]"
-    "test_server_updates_text_value[chromium]"
-    "test_text_input_change_callback[chromium]"
-    "test_dropdown_selection_callback[chromium]"
-    "test_server_value_update_round_trip[chromium]"
-    "test_form_dirty_clears_on_submit_to_peer[chromium]"
-
-    # playwright._impl._errors.TimeoutError: Locator.wait_for: Timeout 5000ms exceeded.
-    "test_long_underscore_label_wraps_within_container[chromium]"
-    "test_command_description_update[chromium]"
-    "test_command_icon_update[chromium]"
-
-    # playwright._impl._errors.TargetClosedError: Browser.new_context: Target page, context or browser has been closed
-    "test_late_joining_client_sees_dirty_form[chromium]"
-    "test_per_client_form_dirty_is_isolated[chromium]"
-    "test_late_joining_client_sees_state[chromium]"
-    "test_scene_node_drag_callbacks[chromium]"
-    "test_scene_node_drag_filter_rejects_wrong_modifier[chromium]"
-    "test_form_dirty_syncs_to_peer[chromium]"
-
-    # AssertionError: Locator expected to have Value 'initial'
-    "test_gui_state_sync_text[chromium]"
-
     # assert 0 != 0
     # (only when xdist)
     "test_server_port_is_freed"
   ];
 
-  # 96 failed, 577 passed, 14 warnings on aarch64-linux
-  doInstallCheck = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64;
-
   pythonImportsCheck = [
     "viser"
   ];
