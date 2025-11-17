From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_140: Add patch to support powerpc64-*-gnuabielfv* triplet format
Date: Mon, 17 Nov 2025 13:29:32 +0000
Message-ID: <462576.patch.4e7beb265f00@nixpkgs.nixlore.dev>
In-Reply-To: <462576@nixpkgs.nixlore.dev>
References: <462576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462576/commits/4e7beb265f00fc02d72881007ccccd379ae3d69f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed a branch in the C compiler -> rustc triplet mapping code (gnuabielfv1 -> gnu, gnuabielfv2 -> gnuelfv2).
---
 .../interpreters/spidermonkey/common.nix      |  4 +++
 .../ppc64-explicit-elf-abi-support.patch      | 30 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/interpreters/spidermonkey/ppc64-explicit-elf-abi-support.patch

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index be7cd39b66f0..623c977fbfd3 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -56,6 +56,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://src.fedoraproject.org/rpms/mozjs140/raw/49492baa47bc1d7b7d5bc738c4c81b4661302f27/f/9aa8b4b051dd539e0fbd5e08040870b3c712a846.patch";
       hash = "sha256-SsyO5g7wlrxE7y2+VTHfmUDamofeZVqge8fv2y0ZhuU=";
     })
+
+    # fixes GCC -> rustc translation of ppc64 triplets that specify ELF ABI version
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=2093443
+    ./ppc64-explicit-elf-abi-support.patch
   ]
   ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
     # Fixes i686 build, https://bugzilla.mozilla.org/show_bug.cgi?id=1729459
diff --git a/pkgs/development/interpreters/spidermonkey/ppc64-explicit-elf-abi-support.patch b/pkgs/development/interpreters/spidermonkey/ppc64-explicit-elf-abi-support.patch
new file mode 100644
index 000000000000..26daa9a6f282
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/ppc64-explicit-elf-abi-support.patch
@@ -0,0 +1,30 @@
+diff '--color=auto' -ruN a/build/moz.configure/rust.configure b/build/moz.configure/rust.configure
+--- a/build/moz.configure/rust.configure	2026-09-22 21:19:41.000000000 +0200
++++ b/build/moz.configure/rust.configure	2026-11-16 15:03:39.564042893 +0100
+@@ -387,6 +387,26 @@
+                         return c.rust_target
+                 return matches[0].rust_target
+ 
++        # GCC targeting big-endian 64-bit POWER w/ glibc allows specifying an ELF ABI version in the triplet
++        # (powerpc64-unknown-linux-gnuabielfv1, powerpc64-unknown-linux-gnuabielfv2)
++        # rustc uses -gnu for ELFv1, and since 1.98 it supports -gnuelfv2 for ELFv2. convert GCC -> rustc
++        if host_or_target.cpu == "ppc64" and host_or_target.endianness == "big" and host_or_target.raw_os.startswith("linux-gnuabielfv"):
++            matches = [
++                c
++                for c in candidates
++                if c.rust_target.startswith("powerpc64-")
++                and c.rust_target.endswith("-linux-{}".format(
++                    "gnuelfv2"
++                    if host_or_target.raw_os.endswith("-gnuabielfv2")
++                    else "gnu"
++                ))
++            ]
++            # As below, correlate on the (normalized) vendor.
++            for c in matches:
++                if c.target.vendor == vendor:
++                    return c.rust_target
++            return matches[0].rust_target
++
+         # See if we can narrow down on the exact alias.
+         # We use the sub_configure_alias to keep support mingw32 triplets as input.
+         narrowed = [
