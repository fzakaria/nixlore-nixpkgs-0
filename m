From: "seer" <kanazawahere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustdesk: add xdotool to rpath so mouse click injection works on X11
Date: Sun, 27 Sep 2026 13:08:45 +0000
Message-ID: <567486.patch.2eb492dfe96c@nixpkgs.nixlore.dev>
In-Reply-To: <567486@nixpkgs.nixlore.dev>
References: <567486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567486/commits/2eb492dfe96c27688cd1d5b3f5f486d486c2a862
X-GitHub-Login: kanazawahere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildInputs already links xdotool (for libxdo, used by the enigo crate
to inject mouse clicks on Linux/X11 — see libs/enigo/src/linux/xdo.rs
upstream), but postFixup only patched rpath for
libayatana-appindicator, so the built binary never actually finds
libxdo.so at runtime.

Symptom: RustDesk connects fine, remote mouse MOVE works (uses a
separate XTest path), but CLICK silently does nothing. The only trace
is a one-time startup log line easy to miss:

  WARN [libs/enigo/src/linux/xdo.rs:98] Failed to create xdo context,
  xdo functions will be disabled

Setting LD_LIBRARY_PATH does not help, because RustDesk's --service
process re-execs itself via `sudo -u <user> ...` to drop privileges
for the actual --server process, and sudo strips LD_LIBRARY_PATH by
default (security hardening against library-injection privilege
escalation) even with -E. Patching the rpath at build time is
unaffected by that and is the correct fix.

Verified: built a local override that copies the derivation output
and does `patchelf --add-rpath "\${xdotool}/lib" ...`, confirmed with
live X11 event capture (xinput test-xi2) that RawButtonPress/
RawButtonRelease events, absent before, now arrive from a real
RustDesk mobile-client connection after the rpath fix.

Claude-Session: https://claude.ai/code/session_01LpvgLULbRzHLihL2JjUv97
---
 pkgs/by-name/ru/rustdesk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index 37c7ea538880..9233fa5a05bb 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -135,7 +135,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    patchelf --add-rpath "${libayatana-appindicator}/lib" "$out/lib/rustdesk/rustdesk"
+    patchelf --add-rpath "${libayatana-appindicator}/lib:${xdotool}/lib" "$out/lib/rustdesk/rustdesk"
   '';
 
   env = {
