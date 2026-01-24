From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.kmscon: init
Date: Sat, 24 Jan 2026 00:24:15 +0000
Message-ID: <483223.patch.a97d0c5988e3@nixpkgs.nixlore.dev>
In-Reply-To: <483223@nixpkgs.nixlore.dev>
References: <483223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483223/commits/a97d0c5988e38abd1edad9900dee4d08c6f5b081
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/kmscon.nix    | 43 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/tests/kmscon.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 512082e29494..2298d708f46f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -834,6 +834,7 @@ in
   kimai = runTest ./kimai.nix;
   kismet = runTest ./kismet.nix;
   kmonad = runTest ./kmonad.nix;
+  kmscon = runTest ./kmscon.nix;
   knot = runTest ./knot.nix;
   komga = runTest ./komga.nix;
   komodo-periphery = runTest ./komodo-periphery.nix;
diff --git a/nixos/tests/kmscon.nix b/nixos/tests/kmscon.nix
new file mode 100644
index 000000000000..0eb7e941bd84
--- /dev/null
+++ b/nixos/tests/kmscon.nix
@@ -0,0 +1,43 @@
+{ ... }:
+{
+  name = "kmscon";
+
+  nodes.machine =
+    {
+      pkgs,
+      lib,
+      ...
+    }:
+    {
+      imports = [
+        ./common/user-account.nix
+      ];
+
+      services.kmscon = {
+        enable = true;
+        hwRender = true;
+        fonts = [
+          {
+            name = "JetBrainsMono Nerd Font";
+            package = pkgs.nerd-fonts.jetbrains-mono;
+          }
+        ];
+        package = pkgs.kmscon;
+      };
+    };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.succeed(":")
+    # ^ this create a screen
+
+    with subtest("ensure we can open a tty"):
+      machine.wait_for_text("machine login:")
+      machine.send_chars("alice\n")
+      machine.wait_for_text("Password:")
+      machine.send_chars("foobar\n")
+      machine.wait_for_text("alice@machine")
+      machine.screenshot("tty.png")
+  '';
+}
