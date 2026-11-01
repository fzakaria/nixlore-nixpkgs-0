From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/chromium: assert copied policy file modes
Date: Sun, 01 Nov 2026 16:12:46 +0000
Message-ID: <581819.patch.c1e7a4f42d65@nixpkgs.nixlore.dev>
In-Reply-To: <581819@nixpkgs.nixlore.dev>
References: <581819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581819/commits/c1e7a4f42d659c1e328b7f788cb23eee3689e119
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/chromium.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index b1df6c36f008..aebfcf846969 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -27,7 +27,10 @@
 
       programs.chromium = {
         enable = true;
+        homepageLocation = "https://example.org";
+        extraOpts.BrowserSignin = 0;
         extraOptsRecommended = {
+          SpellcheckEnabled = true;
           # Set policy for Memory Saver, so we don't race against a
           # "Make Chromium faster" in-product help promo (pop-up):
           HighEfficiencyModeEnabled = false;
@@ -47,6 +50,12 @@
   testScript = ''
     machine.wait_for_x()
 
+    with subtest("policy files are regular files with mode 0644"):
+        for browser in ("chromium", "opt/chrome", "brave"):
+            for policy in ("managed/default.json", "managed/extra.json", "recommended/extra.json"):
+                path = f"/etc/{browser}/policies/{policy}"
+                machine.succeed(f"test -f {path} && test ! -L {path} && test $(stat -c %a {path}) = 644")
+
     with subtest("file:///"):
         machine.execute("runuser alice chromium file:/// >&2 &")
         machine.wait_for_window("Index of /")
