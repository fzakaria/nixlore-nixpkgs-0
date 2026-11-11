From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] asahi-va-driver: init at 2.0
Date: Wed, 11 Nov 2026 09:16:01 +0000
Message-ID: <586630.patch.7893db68ec8e@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/7893db68ec8e1c1f07b12b85b5db1d733f85dbb7
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a VA-API (libva) backend driver focusing on Apple Silicon.

This was previously "just another" fork of libva-v4l2_request,
but It got adopted by github.com/AsahiLinux since, renamed etc, so it
can be shipped in nixpkgs.

This is very similar to the expression that initially landed in n-a-s
at https://github.com/nix-community/nixos-apple-silicon/pull/544.

I updated it to the new source, removed the (now obsolete) .so renaming,
and added myself as a maintainer too.

Link: https://github.com/nix-community/nixos-apple-silicon/issues/572
(cherry picked from commit 838a0884e70bbdb853c7d9d388769c5b6bfac6ac)
---
 pkgs/by-name/as/asahi-va-driver/package.nix | 57 +++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/as/asahi-va-driver/package.nix

diff --git a/pkgs/by-name/as/asahi-va-driver/package.nix b/pkgs/by-name/as/asahi-va-driver/package.nix
new file mode 100644
index 000000000000..6e697e6c0d29
--- /dev/null
+++ b/pkgs/by-name/as/asahi-va-driver/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  libva,
+  libdrm,
+  linuxHeaders,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "asahi-va-driver";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "AsahiLinux";
+    repo = "asahi-va-driver";
+    tag = finalAttrs.version;
+    hash = "sha256-caIFHEBrgMhxLoXLJCn3JrZPcy3MAox5apXjvy3RxI8=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    libva
+    libdrm
+    linuxHeaders
+  ];
+
+  mesonFlags = [
+    "-Ddriverdir=${placeholder "out"}/lib/dri"
+  ];
+
+  meta = {
+    description = "VA-API (libva) backend driver for V4L2 stateless video decoders.";
+    longDescription = ''
+      A fork of the upstream https://xff.cz/git/libva-v4l2_request/. This version focuses on Apple Silicon.
+
+      When support is available in the kernel and hardware, this allows hardware decoding of MPEG-2, H.264, HEVC, VP8, VP9 and AV1 through VA-API. AVD has support for all of these apart from VP8 and MPEG-2, though AV-1 is only supported on M3+.
+    '';
+    homepage = "https://github.com/AsahiLinux/asahi-va-driver";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      flokli
+      sempiternal-aurora
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
