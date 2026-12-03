From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.thunderbird: init
Date: Thu, 03 Dec 2026 01:12:03 +0000
Message-ID: <596874.patch.547f7c39fa76@nixpkgs.nixlore.dev>
In-Reply-To: <596874@nixpkgs.nixlore.dev>
References: <596874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596874/commits/547f7c39fa766de8a46bbc5d3dbf78d7d34fc3d6
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.2-Astra medium
---
 nixos/tests/all-tests.nix   |  1 +
 nixos/tests/thunderbird.nix | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 nixos/tests/thunderbird.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 07b421b81806..c0a0318b6c5a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1909,6 +1909,7 @@ in
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
   thanos = runTest ./thanos.nix;
   thelounge = runTest ./thelounge.nix;
+  thunderbird = runTest ./thunderbird.nix;
   tiddlywiki = runTest ./tiddlywiki.nix;
   tigervnc = handleTest ./tigervnc.nix { };
   tika = runTest ./tika.nix;
diff --git a/nixos/tests/thunderbird.nix b/nixos/tests/thunderbird.nix
new file mode 100644
index 000000000000..8f92e24249d8
--- /dev/null
+++ b/nixos/tests/thunderbird.nix
@@ -0,0 +1,18 @@
+{
+  name = "thunderbird";
+
+  containers.machine = {
+    imports = [ ./common/x11.nix ];
+    programs.thunderbird.enable = true;
+  };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+    machine.succeed("thunderbird >&2 &")
+    machine.wait_for_window("Thunderbird")
+    machine.wait_for_text("Add your email address")
+    machine.screenshot("startup")
+  '';
+}
