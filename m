From: "Rui Jiang" <me@ruijiang.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: fix dangling test chip lifetime
Date: Mon, 14 Sep 2026 20:54:34 +0000
Message-ID: <563332.patch.45cad503a7a0@nixpkgs.nixlore.dev>
In-Reply-To: <563332@nixpkgs.nixlore.dev>
References: <563332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563332/commits/45cad503a7a0873ff8fa0542d749b495631808b0
X-GitHub-Login: ruiiiijiiiiang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup_bad_chip() helper passed the address of a stack-local mock_chip to
setup_chip(), which retained the pointer after the helper returned. On AArch64
this caused the bad-chip unit test to observe corrupted chip metadata and fail.

Keep the mock chip alive for the test by giving it static storage duration,
while preserving the existing initialization behavior. This is a temporary
downstream fix until flashrom includes an upstream correction.

Fixes NixOS/nixpkgs#558302

Assisted-by: Codex (GPT-5)
---
 .../fl/flashrom/fix-bad-chip-test-lifetime.patch     | 12 ++++++++++++
 pkgs/by-name/fl/flashrom/package.nix                 |  4 ++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/fl/flashrom/fix-bad-chip-test-lifetime.patch

diff --git a/pkgs/by-name/fl/flashrom/fix-bad-chip-test-lifetime.patch b/pkgs/by-name/fl/flashrom/fix-bad-chip-test-lifetime.patch
new file mode 100644
index 000000000000..3bc52f9535b6
--- /dev/null
+++ b/pkgs/by-name/fl/flashrom/fix-bad-chip-test-lifetime.patch
@@ -0,0 +1,12 @@
+--- a/tests/chip.c
++++ b/tests/chip.c
+@@ -781,7 +781,8 @@ static void setup_bad_chip(struct flashrom_flashctx *flashctx)
+ 	g_test_read_injector = NULL;
+ 	g_test_erase_injector[0] = NULL;
+ 
+-	struct flashchip mock_chip = chip_bad;
++	static struct flashchip mock_chip;
++	mock_chip = chip_bad;
+ 	const char *param = ""; /* Default values for all params. */
+ 
+ 	setup_chip(flashctx, &mock_chip, param, NULL);
diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 9c41da63efbb..66c392dcd49b 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZUycYXRcJQzTtczQ5W/EPudpgPkqXgeEIEIGOdZpdaI=";
   };
 
+  # FIXME: Remove once flashrom includes an upstream fix for the dangling
+  # mock_chip pointer in setup_bad_chip. See NixOS/nixpkgs#558302.
+  patches = [ ./fix-bad-chip-test-lifetime.patch ];
+
   nativeBuildInputs = [
     git
     meson
