From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mew: fix build
Date: Mon, 04 May 2026 11:12:37 +0000
Message-ID: <516460.patch.932cf18b46b3@nixpkgs.nixlore.dev>
In-Reply-To: <516460@nixpkgs.nixlore.dev>
References: <516460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516460/commits/932cf18b46b3db2ba765dbe3496a2971e27cad72
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mew/package.nix               |  2 +
 .../me/mew/typed-wayland-listeners.patch      | 70 +++++++++++++++++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/me/mew/typed-wayland-listeners.patch

diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
index 256eb081c148..cd961a8d096b 100644
--- a/pkgs/by-name/me/mew/package.nix
+++ b/pkgs/by-name/me/mew/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation {
     "PREFIX=$(out)"
   ];
 
+  patches = [ ./typed-wayland-listeners.patch ];
+
   postFixup = ''
     substituteInPlace $out/bin/mew-run \
       --replace-fail \
diff --git a/pkgs/by-name/me/mew/typed-wayland-listeners.patch b/pkgs/by-name/me/mew/typed-wayland-listeners.patch
new file mode 100644
index 000000000000..6ec67252f760
--- /dev/null
+++ b/pkgs/by-name/me/mew/typed-wayland-listeners.patch
@@ -0,0 +1,70 @@
+--- a/mew.c
++++ b/mew.c
+@@ -768,7 +768,7 @@
+ 
+ static const struct wl_keyboard_listener keyboard_listener = {
+ 	.keymap = keyboard_handle_keymap,
+-	.enter = noop,
++	.enter = NULL,
+ 	.leave = keyboard_handle_leave,
+ 	.key = keyboard_handle_key,
+ 	.modifiers = keyboard_handle_modifiers,
+@@ -816,10 +816,10 @@
+ }
+ 
+ static const struct wl_surface_listener surface_listener = {
+-	.enter = noop,
+-	.leave = noop,
++	.enter = NULL,
++	.leave = NULL,
+ 	.preferred_buffer_scale = surface_handle_preferred_scale,
+-	.preferred_buffer_transform = noop,
++	.preferred_buffer_transform = NULL,
+ };
+ 
+ static void
+@@ -833,7 +833,7 @@
+ }
+ 
+ static const struct wl_data_device_listener data_device_listener = {
+-	.data_offer = noop,
++	.data_offer = NULL,
+ 	.selection = data_device_handle_selection,
+ };
+ 
+@@ -847,12 +847,12 @@
+ }
+ 
+ static const struct wl_output_listener output_listener = {
+-	.geometry = noop,
+-	.mode = noop,
+-	.done = noop,
+-	.scale = noop,
++	.geometry = NULL,
++	.mode = NULL,
++	.done = NULL,
++	.scale = NULL,
+ 	.name = output_handle_name,
+-	.description = noop,
++	.description = NULL,
+ };
+ 
+ static void
+@@ -871,7 +871,7 @@
+ 
+ static const struct wl_seat_listener seat_listener = {
+ 	.capabilities = seat_handle_capabilities,
+-	.name = noop,
++	.name = NULL,
+ };
+ 
+ static void
+@@ -902,7 +902,7 @@
+ 
+ static const struct wl_registry_listener registry_listener = {
+ 	.global = registry_handle_global,
+-	.global_remove = noop,
++	.global_remove = NULL,
+ };
+ 
+ static void
