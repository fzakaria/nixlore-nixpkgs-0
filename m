From: "Hongri Cui" <hongri.cui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] herdr: point notify-send at libnotify store path
Date: Thu, 29 Oct 2026 08:14:50 +0000
Message-ID: <580423.patch.273322aac23b@nixpkgs.nixlore.dev>
In-Reply-To: <580423@nixpkgs.nixlore.dev>
References: <580423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580423/commits/273322aac23bec462d9af956078493ee3ebce0ec
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

herdr spawns `notify-send` by name for `ui.toast.delivery = "system"`, and a
missing binary is not an error: `run_notification_command` maps
`ErrorKind::NotFound` to `Ok(false)`, and the caller only warns on `Err`. So
with the current package, system toasts silently do nothing unless the user
happens to have libnotify on `PATH` — the failure mode has no log line to
find.

Patch the program name to the libnotify output, the same step
numtide/llm-agents.nix applies (numtide/llm-agents.nix#8325). Linux only:
macOS tries `terminal-notifier` and falls back to `osascript`, both from the
system.

This is not free: libnotify pulls in glib, gdk-pixbuf and their image
libraries, so the closure grows from 77 MB to 110 MB.

Assisted-by: Pi (deepseek-v4.1-flash)
---
 pkgs/by-name/he/herdr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
index 9eeb4c8a8e43..64d8a6e80303 100644
--- a/pkgs/by-name/he/herdr/package.nix
+++ b/pkgs/by-name/he/herdr/package.nix
@@ -6,6 +6,7 @@
   zig_0_16,
   installAgentSkills,
   installShellFiles,
+  libnotify,
   cctools,
   xcbuild,
   versionCheckHook,
@@ -45,6 +46,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch =
     lib.optionalString stdenv.hostPlatform.isLinux ''
+      # `ui.toast.delivery = "system"` silently no-ops when notify-send is not on PATH.
+      substituteInPlace src/platform/linux.rs \
+        --replace-fail 'let mut cmd = command("notify-send");' \
+          'let mut cmd = command("${lib.getExe' libnotify "notify-send"}");'
+
       substituteInPlace vendor/libghostty-vt/src/build/GhosttyLibVt.zig \
         --replace-fail 'lib.bundle_compiler_rt = true;' 'lib.bundle_compiler_rt = false;' \
         --replace-fail 'lib.bundle_ubsan_rt = true;' 'lib.bundle_ubsan_rt = false;'
