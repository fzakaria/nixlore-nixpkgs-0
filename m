From: "Leonard-Orlando Jonathan Menzel" <leonard-orlando.jonathan.menzel@stud.th-luebeck.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Mon, 28 Jul 2025 20:12:43 +0000
Message-ID: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
In-Reply-To: <429180@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180/commits/1553eb90fddb488527be385d5ae60eb9983806f2
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/anki/addons/default.nix            |  2 +
 .../addons/puppy-reinforcement/default.nix    | 39 +++++++++++++++++++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/games/anki/addons/puppy-reinforcement/default.nix

diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
index d602b1ea877e..67799dbc771d 100644
--- a/pkgs/games/anki/addons/default.nix
+++ b/pkgs/games/anki/addons/default.nix
@@ -10,6 +10,8 @@
 
   passfail2 = callPackage ./passfail2 { };
 
+  puppy-reinforcement = callPackage ./puppy-reinforcement { };
+
   recolor = callPackage ./recolor { };
 
   reviewer-refocus-card = callPackage ./reviewer-refocus-card { };
diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
new file mode 100644
index 000000000000..f4550d60bec8
--- /dev/null
+++ b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "puppy-reinforcement";
+  version = "1.1.1";
+  src = fetchFromGitHub {
+    owner = "glutanimate";
+    repo = "puppy-reinforcement";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-y52AjmYrFTcTwd4QAcJzK5R9wwxUSlvnN3C2O/r5cHk=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/src/puppy_reinforcement";
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Encourage learners with pictures of cute puppies";
+    longDescription = ''
+      The options to configure this add-on can be found [here](https://github.com/glutanimate/puppy-reinforcement/blob/v${finalAttrs.version}/src/puppy_reinforcement/config.md).
+      Extra images can also be added with `userFiles`.
+
+      Example:
+
+      ```nix
+      pkgs.ankiAddons.puppy-reinforcement.withConfig {
+        config = {
+          encourage_every = 5;
+        };
+        userFiles = ./my-folder-of-the-most-cute-dogos;
+      }
+      ```
+    '';
+    homepage = "https://ankiweb.net/shared/info/1722658993";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ lomenzel ];
+  };
+})
