From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.fish-colored-man: init at 0-unstable-2021-07-16
Date: Mon, 02 Nov 2026 17:55:36 +0000
Message-ID: <582333.patch.cebe677f83e9@nixpkgs.nixlore.dev>
In-Reply-To: <582333@nixpkgs.nixlore.dev>
References: <582333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582333/commits/cebe677f83e9f9cbcc1b18c8f9012b37a3be857e
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix          |  2 ++
 pkgs/shells/fish/plugins/fish-colored-man.nix | 24 +++++++++++++++++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/fish-colored-man.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index cc62f7e0adff..4c9a26a94131 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -40,6 +40,8 @@ lib.makeScope newScope (
 
     fish-bd = callPackage ./fish-bd.nix { };
 
+    fish-colored-man = callPackage ./fish-colored-man.nix { };
+
     # Fishtape 2.x and 3.x aren't compatible,
     # but both versions are used in the tests of different other plugins.
     fishtape = callPackage ./fishtape.nix { };
diff --git a/pkgs/shells/fish/plugins/fish-colored-man.nix b/pkgs/shells/fish/plugins/fish-colored-man.nix
new file mode 100644
index 000000000000..dfe3653f520a
--- /dev/null
+++ b/pkgs/shells/fish/plugins/fish-colored-man.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+
+buildFishPlugin {
+  pname = "fish-colored-man";
+  version = "0-unstable-2021-07-16";
+
+  src = fetchFromGitHub {
+    owner = "decors";
+    repo = "fish-colored-man";
+    rev = "1ad8fff696d48c8bf173aa98f9dff39d7916de0e";
+    hash = "sha256-uoZ4eSFbZlsRfISIkJQp24qPUNqxeD0JbRb/gVdRYlA=";
+  };
+
+  meta = {
+    description = "Fish shell plugin that brings colors to man pages";
+    homepage = "https://github.com/decors/fish-colored-man";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dasj19 ];
+  };
+}
