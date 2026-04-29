From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.viser: disable more flaky tests
Date: Wed, 29 Apr 2026 22:59:57 +0000
Message-ID: <514883.patch.956827ecda0f@nixpkgs.nixlore.dev>
In-Reply-To: <514883@nixpkgs.nixlore.dev>
References: <514883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514883/commits/956827ecda0ff59f815033bc932423a1f3a2055a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 8ef63b058a34..617746916f31 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -150,7 +150,12 @@ buildPythonPackage (finalAttrs: {
     PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = true;
   };
 
+  # flaky tests
   disabledTests = [
+    # AssertionError: Locator expected to be hidden
+    "test_fuzzy_search_filters_commands[chromium]"
+    "test_form_dirty_shows_on_sender[chromium]"
+
     # AssertionError: Locator expected to be visible
     "test_modal_renders_with_content[chromium]"
     "test_rgb_color_picker_renders[chromium]"
@@ -172,11 +177,20 @@ buildPythonPackage (finalAttrs: {
     "test_text_input_change_callback[chromium]"
     "test_dropdown_selection_callback[chromium]"
     "test_server_value_update_round_trip[chromium]"
+    "test_form_dirty_clears_on_submit_to_peer[chromium]"
 
     # playwright._impl._errors.TimeoutError: Locator.wait_for: Timeout 5000ms exceeded.
     # (same issue with 20s)
     "test_long_underscore_label_wraps_within_container[chromium]"
 
+    # playwright._impl._errors.TargetClosedError: Browser.new_context: Target page, context or browser has been closed
+    "test_late_joining_client_sees_dirty_form[chromium]"
+    "test_per_client_form_dirty_is_isolated[chromium]"
+    "test_late_joining_client_sees_state[chromium]"
+    "test_scene_node_drag_callbacks[chromium]"
+    "test_scene_node_drag_filter_rejects_wrong_modifier[chromium]"
+    "test_form_dirty_syncs_to_peer[chromium]"
+
     # AssertionError: Locator expected to have Value 'initial'
     "test_gui_state_sync_text[chromium]"
 
