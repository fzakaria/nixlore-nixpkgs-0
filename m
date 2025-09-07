From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.ai: init at 0-unstable-2025-02-14
Date: Sun, 07 Sep 2025 20:52:14 +0000
Message-ID: <441041.patch.6c3ae0b70e4d@nixpkgs.nixlore.dev>
In-Reply-To: <441041@nixpkgs.nixlore.dev>
References: <441041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441041/commits/6c3ae0b70e4d5b1ebae495bad867c0e837e54068
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/ai.nix      | 23 +++++++++++++++++++++++
 pkgs/shells/fish/plugins/default.nix |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/ai.nix

diff --git a/pkgs/shells/fish/plugins/ai.nix b/pkgs/shells/fish/plugins/ai.nix
new file mode 100644
index 000000000000..f63d13ed9af6
--- /dev/null
+++ b/pkgs/shells/fish/plugins/ai.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+}:
+buildFishPlugin {
+  pname = "ai";
+  version = "0-unstable-2025-02-14";
+
+  src = fetchFromGitHub {
+    owner = "derekstavis";
+    repo = "fish-ai";
+    rev = "b22952232fbf71287c56c8a09c8be2f938d33b51";
+    sha256 = "sha256-ogkbNX+e5qaEbW+iO3na8JC2Xfk/9BndXRm2AcHyOmc=";
+  };
+
+  meta = {
+    description = "Don't remember the command, use AI to figure out";
+    homepage = "https://github.com/derekstavis/fish-ai";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 22c9dc819e73..802dbf527009 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -8,6 +8,8 @@ lib.makeScope newScope (
   self:
   with self;
   {
+    ai = callPackage ./ai.nix { };
+
     async-prompt = callPackage ./async-prompt.nix { };
 
     autopair = callPackage ./autopair.nix { };
