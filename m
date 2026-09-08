From: "AIBlizzard" <325964303+AIBlizzard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] hermes: add avahi to RUNPATH for runtime dlopen
Date: Tue, 08 Sep 2026 13:22:54 +0000
Message-ID: <561261.patch.7872da85fc04@nixpkgs.nixlore.dev>
In-Reply-To: <561261@nixpkgs.nixlore.dev>
References: <561261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561261/commits/7872da85fc047334236fa7a356d2fbfd46067b10
X-GitHub-Login: AIBlizzard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hermes dlopen()s libavahi-common.so.3 at runtime for mDNS discovery,
so the linker never records it as a NEEDED dependency and
autoPatchelfHook does not add it to the RPATH. Without the library on
the runtime path Hermes logs:

  Error: Couldn't find any of the following libraries:
  [libavahi-common.so.3, libavahi-common.so]

Use appendRunpaths, which is consumed by auto-patchelf
(--append-rpaths), to add the avahi lib dir to the binary RUNPATH.

Signed-off-by: NCBlizzard <ncblizzard@users.noreply.github.com>
Signed-off-by: AIBlizzard <325964303+AIBlizzard@users.noreply.github.com>
---
 pkgs/by-name/he/hermes/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/he/hermes/package.nix b/pkgs/by-name/he/hermes/package.nix
index 840f4ba8681d..0f1f4be1c27f 100644
--- a/pkgs/by-name/he/hermes/package.nix
+++ b/pkgs/by-name/he/hermes/package.nix
@@ -16,6 +16,7 @@
   # any other version — so pin the matching versioned boost explicitly rather
   # than the default (which is 1.91 on current nixpkgs and would trigger the
   # download). boost189 is available across nixpkgs versions.
+  avahi,
   boost189,
   curl,
   libcap,
@@ -132,6 +133,9 @@ stdenv'.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     wayland-scanner
+    # referenced by appendRunpaths (below) so the avahi store path is a build
+    # dependency and libavahi-common.so.3 can be resolved at runtime
+    avahi
     # prebuilt static FFmpeg libs need these at link time
     autoPatchelfHook
   ]
@@ -208,6 +212,14 @@ stdenv'.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Hermes dlopen()s libavahi-common.so.3 at runtime for mDNS discovery, so
+  # the linker never records it as NEEDED and auto-patchelf would not add it
+  # to the RPATH on its own. appendRunpaths is consumed by auto-patchelf
+  # (--append-rpaths) and adds the avahi lib dir to the binary's RUNPATH.
+  appendRunpaths = [
+    "${avahi}/lib"
+  ];
+
   # Explicit, deterministic install check. Running `hermes` with no args
   # starts the streaming server and never exits (would hang CI), so check
   # `--help` instead, which prints usage and exits 0.
