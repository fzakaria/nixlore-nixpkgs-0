From: "Shiven Garia" <shivengaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] systemd: set kexec-path meson option
Date: Sat, 21 Mar 2026 14:59:12 +0000
Message-ID: <501962.patch.ffe0111b604f@nixpkgs.nixlore.dev>
In-Reply-To: <501962@nixpkgs.nixlore.dev>
References: <501962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501962/commits/ffe0111b604fa8b40cde278c0df920c09be1c6dc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since systemd/systemd@c3f32b9, meson no longer probes $PATH to
locate kexec and instead hardcodes /usr/bin/kexec unless the
-Dkexec-path option is explicitly set.

kexec has probably only ever worked on NixOS because of the
fallback codepath in shutdown.c that reboots via RB_KEXEC when
the kexec binary isn't found.

Fixes #498149
---
 pkgs/os-specific/linux/systemd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 77d8b4666219..b1cf61f349a5 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -560,6 +560,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "loadkeys-path" "${kbd}/bin/loadkeys")
     (lib.mesonOption "setfont-path" "${kbd}/bin/setfont")
   ]
+  ++ lib.optionals withKexectools [
+    (lib.mesonOption "kexec-path" "${kexec-tools}/bin/kexec")
+  ]
   ++ lib.optionals withKmod [
     (lib.mesonOption "kmod-path" "${kmod}/bin/kmod")
   ]
