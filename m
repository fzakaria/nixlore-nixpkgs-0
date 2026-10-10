From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.llm: prefix collected plugin tests
Date: Sat, 10 Oct 2026 17:34:04 +0000
Message-ID: <572557.patch.64bd5b056302@nixpkgs.nixlore.dev>
In-Reply-To: <572557@nixpkgs.nixlore.dev>
References: <572557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572557/commits/64bd5b056302db7be3c409fcf80a496abc9d54f3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index eeb9194dbafb..6dff43add808 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -256,8 +256,15 @@ let
         ${plugin.pname} = callPackage ./mk-plugin-test.nix { inherit llm plugin; };
       };
 
-      # include tests for all the plugins
-      tests = lib.mergeAttrsList (map (name: python.pkgs.${name}.tests or { }) withPluginsArgNames);
+      # Prefix plugin tests so shared test names do not overwrite each other.
+      tests = lib.mergeAttrsList (
+        map (
+          pluginName:
+          lib.mapAttrs' (testName: test: lib.nameValuePair "${pluginName}-${testName}" test) (
+            python.pkgs.${pluginName}.tests or { }
+          )
+        ) withPluginsArgNames
+      );
     };
 
     meta = {
