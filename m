From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.ros2-fish: init at 0-unstable-2025-04-16
Date: Tue, 28 Apr 2026 20:40:37 +0000
Message-ID: <514540.patch.21d3a961ecf2@nixpkgs.nixlore.dev>
In-Reply-To: <514540@nixpkgs.nixlore.dev>
References: <514540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514540/commits/21d3a961ecf2285efe37f66a273b7d36ae36741c
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix   |  2 ++
 pkgs/shells/fish/plugins/ros2-fish.nix | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/ros2-fish.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 0620be997416..fd85955d269c 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -79,6 +79,8 @@ lib.makeScope newScope (
 
     pure = callPackage ./pure.nix { };
 
+    ros2-fish = callPackage ./ros2-fish.nix { };
+
     sdkman-for-fish = callPackage ./sdkman-for-fish.nix { };
 
     spark = callPackage ./spark.nix { };
diff --git a/pkgs/shells/fish/plugins/ros2-fish.nix b/pkgs/shells/fish/plugins/ros2-fish.nix
new file mode 100644
index 000000000000..7147781e6a01
--- /dev/null
+++ b/pkgs/shells/fish/plugins/ros2-fish.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "ros2.fish";
+  version = "0-unstable-2025-04-16";
+
+  src = fetchFromGitHub {
+    owner = "kpbaks";
+    repo = "ros2.fish";
+    rev = "2d6d19f3b882f7b5f08707ae9d0a9a3fbc5ec13f";
+    sha256 = "sha256-WWH2eyenMtIPxBs/EZCfag3IfeVZfwUREJYSIbnzFrw=";
+  };
+
+  meta = {
+    description = "Integrates ROS2 with the fish-shell";
+    homepage = "https://github.com/kpbaks/ros2.fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+}
