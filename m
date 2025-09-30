From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] HACK: add cygwin system
Date: Tue, 30 Sep 2025 16:23:50 +0000
Message-ID: <447520.patch.6165e027735e@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/6165e027735e126577f36a9bd8c43024569ba008
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 cygwin-custom.nix | 20 ++++++++++++++++++++
 cygwin-system.nix | 23 +++++++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 cygwin-custom.nix
 create mode 100644 cygwin-system.nix

diff --git a/cygwin-custom.nix b/cygwin-custom.nix
new file mode 100644
index 000000000000..47a5db76930e
--- /dev/null
+++ b/cygwin-custom.nix
@@ -0,0 +1,20 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+{
+  imports = [
+    ./cygwin-system.nix
+  ];
+
+  environment.systemPackages = [ pkgs.rsync ];
+
+  nix = {
+    extraOptions = ''
+      secret-key-files = /var/store-key
+    '';
+  };
+}
diff --git a/cygwin-system.nix b/cygwin-system.nix
new file mode 100644
index 000000000000..4af7563b023d
--- /dev/null
+++ b/cygwin-system.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+
+{
+  imports = [
+    ./nixos/maintainers/scripts/cygwin/system.nix
+    ./nixos/maintainers/scripts/cygwin/tarball.nix
+  ];
+
+  nix = {
+    settings.experimental-features = [
+      "nix-command"
+      "flakes"
+    ];
+  };
+
+  nixpkgs.buildPlatform = lib.mkDefault builtins.currentSystem;
+  nixpkgs.hostPlatform = lib.mkDefault "x86_64-cygwin";
+}
