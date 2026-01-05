From: "Valera" <valeratrades@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test: replecation of previously problematic babelFish + git.prompt
Date: Mon, 05 Jan 2026 22:31:42 +0000
Message-ID: <477302.patch.abc4ee8b3055@nixpkgs.nixlore.dev>
In-Reply-To: <477302@nixpkgs.nixlore.dev>
References: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302/commits/abc4ee8b30556c5859056ba9e01c4d84e4f34d04
X-GitHub-Login: valeratrades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/fish.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/tests/fish.nix b/nixos/tests/fish.nix
index a134bf1f68c1..9dfa5b73b897 100644
--- a/nixos/tests/fish.nix
+++ b/nixos/tests/fish.nix
@@ -15,6 +15,21 @@
       documentation.man.enable = false;
     };
 
+  # Test babelfish (default) with shell hooks that use bash `source` command.
+  # This previously failed with "Unknown command: babelfish" because babelfish
+  # wasn't invoked with an absolute path.
+  nodes.babelfish =
+    { pkgs, ... }:
+
+    {
+      programs.fish.enable = true;
+      programs.git.enable = true;
+      programs.git.prompt.enable = true;
+
+      # Avoid slow man cache build
+      documentation.man.enable = false;
+    };
+
   testScript =
     #python
     ''
@@ -30,5 +45,9 @@
       )
       machine.wait_for_file("/etc/fish/config.fish")
       config = machine.succeed("fish_indent -c /etc/fish/config.fish")
+
+      # Test babelfish with git prompt (the fix for "Unknown command: babelfish")
+      babelfish.wait_for_file("/etc/fish/config.fish")
+      babelfish.succeed("fish -ic 'echo babelfish test passed'")
     '';
 }
