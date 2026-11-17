From: "italopaesano" <italopaesano@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk-flutter: fix mouse input being dropped on X11
Date: Tue, 17 Nov 2026 09:37:55 +0000
Message-ID: <589424.patch.1ae9e0916c30@nixpkgs.nixlore.dev>
In-Reply-To: <589424@nixpkgs.nixlore.dev>
References: <589424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589424/commits/1ae9e0916c30fe2205039f936e5b505859b43c11
X-GitHub-Login: italopaesano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.5.0 the vendored libxdo-sys crate is replaced workspace-wide by a
dynamic-loading stub:

    # Cargo.toml
    [patch.crates-io]
    libxdo-sys = { path = "libs/libxdo-sys-stub" }

The stub dlopen()s libxdo at runtime by bare soname, trying libxdo.so.4,
libxdo.so.3 and libxdo.so in turn. Nothing links the library any more, so
there is no DT_NEEDED entry and its directory never reaches the loader's
search path; get_lib() returns None and every xdo function returns failure.

On X11 all four mouse entry points in libs/enigo/src/linux/nix_impl.rs route
exclusively through xdo, so pointer movement, button press and button release
are all dropped. The keyboard keeps working because it tries the tfc crate
(XTEST) first and only falls back to xdo, which is why the breakage looks
partial and is easy to misread.

Wayland sessions are unaffected: setup_uinput / setup_rdp_input set
is_x11 = false and install a custom mouse, so the xdo path is never reached
there. The bug is therefore confined to X11 sessions.

The failure is silent at the default log level: src/server/input_service.rs
wraps the calls in allow_err!, which degrades the error to a debug log. The
only hint is one info-level line:

    libxdo-sys libxdo not found, xdo functions will be disabled

buildDartApplication's dartFixupHook exists for exactly this situation -- its
own comment notes that the RUNPATH of the executable is not used for
dynamically opened libraries -- and puts runtimeDependencies on the wrapper's
LD_LIBRARY_PATH. xdotool is already in buildInputs, so this adds nothing to
the closure.

See also #567486, which fixes the same upstream bug in the sciter rustdesk
package, where the Rust code is the executable and patching its RUNPATH is
sufficient.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ru/rustdesk-flutter/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index d1fc06b2bb1d..adf80558cbbf 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -159,6 +159,13 @@ flutter329.buildFlutterApplication rec {
     wayland-scanner
   ];
 
+  # Since 1.5.0 the vendored libxdo-sys is replaced by libs/libxdo-sys-stub,
+  # which dlopen()s libxdo at runtime, so nothing links it and its directory
+  # never reaches the loader's search path. Every xdo call then fails silently
+  # and all mouse input is dropped. buildDartApplication's fixup hook exists for
+  # exactly this case and adds these to the wrapper's LD_LIBRARY_PATH.
+  runtimeDependencies = [ xdotool ];
+
   prePatch = ''
     chmod -R +w ..
     cd ..
