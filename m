From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/firefox: add font rendering regression test
Date: Sun, 02 Aug 2026 00:49:28 +0000
Message-ID: <548283.patch.015f9007e2ef@nixpkgs.nixlore.dev>
In-Reply-To: <548283@nixpkgs.nixlore.dev>
References: <548283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548283/commits/015f9007e2efa02e16554cdedb5570090720051c
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preventing regressions such as https://github.com/NixOS/nixpkgs/issues/540847

The regression was actually due to a bug in fontconfig,
see https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/9fc06d7048800498e30e168154e7ba7fcc8cc376

But, first, Firefox has applied fixes on their own, see
https://bugzilla.mozilla.org/show_bug.cgi?id=2051021,
and I think it is not in doubt that such a bug affects firefox in a way
making it totally unusasble.
Hence I think this test can be also helpful to detect similar rendering
issues making Firefox unusable (e.g. font coloring errors in the default
config)
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/firefox/font-rendering.nix | 82 ++++++++++++++++++++++++++
 2 files changed, 83 insertions(+)
 create mode 100644 nixos/tests/firefox/font-rendering.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 60b175be2a08..69c08d689f4e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -616,6 +616,7 @@ in
     imports = [ ./firefox.nix ];
     _module.args.firefoxPackage = pkgs.firefox-esr-153;
   };
+  firefox-font-rendering = runTest ./firefox/font-rendering.nix;
   firefox-syncserver = discoverTests (import ./firefox-syncserver.nix);
   firefox_decrypt = runTest ./firefox_decrypt.nix;
   firefoxpwa = runTest ./firefoxpwa.nix;
diff --git a/nixos/tests/firefox/font-rendering.nix b/nixos/tests/firefox/font-rendering.nix
new file mode 100644
index 000000000000..3f9a7e21b484
--- /dev/null
+++ b/nixos/tests/firefox/font-rendering.nix
@@ -0,0 +1,82 @@
+# This test tests following capabilities of Firefox / fontconfig:
+# 1. rendering content of simple HTML body
+#    (least likely to fail -> tested first & basis for screenshot)
+# 2. rendering text in the url bar
+# 3. rendering page title in the tab bar
+#    (preventing regression of https://github.com/NixOS/nixpkgs/issues/540847)
+{
+  lib,
+  ...
+}:
+let
+  inherit (lib.meta) getExe;
+  inherit (lib.strings) escapeNixString;
+
+  # these texts should be different to avoid false positives in the tests
+  pageFileName = "test-page.html";
+  pageTitle = "World Hello"; # mind width of tab bar so everything fits
+  pageBody = "Lorem ipsum dolor sit amet."; # mind maximum width of HTML content so text does not wrap
+
+  # pageTitle must not appear in the body (for 3.)
+  html = ''
+    <!DOCTYPE html>
+    <html>
+      <head><title>${pageTitle}</title></head>
+      <body>
+        <p>${pageBody}</p>
+      </body>
+    </html>
+  '';
+in
+{
+  name = "firefox-font-rendering";
+  meta.maintainers = with lib.maintainers; [
+    Zocker1999NET
+  ];
+  nodes.machine =
+    {
+      config,
+      pkgs,
+      ...
+    }:
+    {
+      imports = [
+        ../common/wayland-cage.nix
+      ];
+
+      programs.firefox.enable = true;
+
+      # increase resolution & scale to help OCR find small text in tab bar
+      services.cage.program = pkgs.writeShellScript "firefox" ''
+        ${getExe pkgs.wlr-randr} --output Virtual-1 --mode 1360x768 --scale 1.3
+        exec firefox file://${pkgs.writeText pageFileName html}
+      '';
+    };
+  enableOCR = true;
+  testScript = ''
+    @polling_condition
+    def firefox_running():
+      "check that firefox is running"
+      # pgrep without -x because /proc/*/comm can be either "firefox" or ".firefox-wrappe", depending on the exact package used
+      machine.succeed("pgrep firefox")
+
+    machine.wait_for_unit("graphical.target")
+
+    firefox_running.wait()
+    with firefox_running:
+      with subtest("1. Firefox renders the page body"):
+        # give cage & Firefox some time to fully open
+        machine.wait_for_text(${escapeNixString pageBody})
+
+      # make screenshot after page is fully loaded to avoid black screenshots
+      machine.screenshot("firefox-page")
+
+      # further timeouts are shorter as page should be fully loaded by now
+
+      with subtest("2. Firefox renders text in url bar"):
+        machine.wait_for_text(${escapeNixString pageFileName}, timeout=20)
+
+      with subtest("3. Firefox renders the page title in tab bar"):
+        machine.wait_for_text(${escapeNixString pageTitle}, timeout=20)
+  '';
+}
