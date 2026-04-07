From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/shells-environment: escape environment.variables values
Date: Tue, 07 Apr 2026 16:19:13 +0000
Message-ID: <507648.patch.672231e74fbf@nixpkgs.nixlore.dev>
In-Reply-To: <507648@nixpkgs.nixlore.dev>
References: <507648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507648/commits/672231e74fbf4914af19f8e254145af36e68ca58
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md        |  2 ++
 nixos/modules/config/shells-environment.nix | 18 +++++++++++++++++-
 nixos/tests/all-tests.nix                   |  1 +
 nixos/tests/shells-environment.nix          | 16 ++++++++++++++++
 4 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/shells-environment.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 2e5d9f73d444..f2f9f615491a 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -242,6 +242,8 @@
 
 - The default packages in `services.jenkins.packages` have been dropped, since not every Jenkins installation needs any package at all. It's more reasonable to leave it empty and let users configure what they need.
 
+- The `environment.variables` option is now escaped of backslashes, newlines and double quotes
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 0623ae6fdaeb..b7c2aa679ca7 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -26,7 +26,23 @@ let
       ];
 
       exportVariables = lib.mapAttrsToList (
-        n: v: ''export ${n}="${lib.concatStringsSep ":" v}"''
+        n: v:
+        ''export ${n}="${
+          lib.concatStringsSep ":" (
+            map (lib.replaceStrings
+              [
+                "\\"
+                "\n"
+                "\""
+              ]
+              [
+                "\\\\"
+                "\\n"
+                "\\\""
+              ]
+            ) v
+          )
+        }"''
       ) allVariables;
     in
     lib.concatStringsSep "\n" exportVariables;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 603f647f0402..649c3b812941 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1463,6 +1463,7 @@ in
   sharkey = runTest ./web-apps/sharkey.nix;
   shattered-pixel-dungeon = runTest ./shattered-pixel-dungeon.nix;
   shelfmark = runTest ./shelfmark.nix;
+  shells-environment = runTest ./shells-environment.nix;
   shiori = runTest ./shiori.nix;
   shoko = import ./shoko.nix { inherit runTest; };
   signal-desktop = runTest ./signal-desktop.nix;
diff --git a/nixos/tests/shells-environment.nix b/nixos/tests/shells-environment.nix
new file mode 100644
index 000000000000..0d23dc99406f
--- /dev/null
+++ b/nixos/tests/shells-environment.nix
@@ -0,0 +1,16 @@
+let
+  myJson = ''{ "key": "my super \n\"quirky\"\n value" }'';
+in
+{
+  name = "shells-environment";
+
+  nodes.machine = {
+    environment.variables = {
+      MY_JSON = myJson;
+    };
+  };
+
+  testScript = ''
+    machine.succeed(r"""[ "$MY_JSON" = '${myJson}' ]""")
+  '';
+}
