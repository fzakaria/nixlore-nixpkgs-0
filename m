From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qemu: --replace -> --replace-fail
Date: Tue, 11 Aug 2026 13:32:18 +0000
Message-ID: <551496.patch.2febe9cff51e@nixpkgs.nixlore.dev>
In-Reply-To: <551496@nixpkgs.nixlore.dev>
References: <551496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551496/commits/2febe9cff51e904a39bef44048b32e44664200b9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 72c09004e547..b38b50cb904c 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -402,14 +402,14 @@ stdenv.mkDerivation (finalAttrs: {
     # time limits are a little meagre for a build machine that's
     # potentially under load.
     substituteInPlace tests/unit/meson.build \
-      --replace 'timeout: slow_tests' 'timeout: 50 * slow_tests'
+      --replace-fail 'timeout: slow_tests' 'timeout: 50 * slow_tests'
     substituteInPlace tests/qtest/meson.build \
-      --replace 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'
+      --replace-fail 'timeout: slow_qtests' 'timeout: 50 * slow_qtests'
 
     # combined with a long package name, some temp socket paths
     # can end up exceeding max socket name len
     substituteInPlace tests/qtest/bios-tables-test.c \
-      --replace 'qemu-test_acpi_%s_tcg_%s' '%s_%s'
+      --replace-fail 'qemu-test_acpi_%s_tcg_%s' '%s_%s'
 
     # get-fsinfo attempts to access block devices, disallowed by sandbox
     sed -i -e '/\/qga\/get-fsinfo/d' -e '/\/qga\/blacklist/d' \
@@ -423,7 +423,7 @@ stdenv.mkDerivation (finalAttrs: {
     # skip test that stalls on darwin, perhaps due to subtle differences
     # in fifo behaviour
     substituteInPlace tests/unit/meson.build \
-      --replace "'test-io-channel-command'" "#'test-io-channel-command'"
+      --replace-fail "'test-io-channel-command'" "#'test-io-channel-command'"
   '';
 
   # Add a ‘qemu-kvm’ wrapper for compatibility/convenience.
