From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] verifyDesktopItemsHook: add documentation
Date: Sat, 29 Aug 2026 12:46:14 +0000
Message-ID: <557684.patch.6390fb427e48@nixpkgs.nixlore.dev>
In-Reply-To: <557684@nixpkgs.nixlore.dev>
References: <557684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557684/commits/6390fb427e4835e169b50f4935c36c9a5983a730
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/verifyDesktopItemsHook.section.md | 46 +++++++++++++++++++++
 doc/nav.json                                |  3 ++
 doc/redirects.json                          |  3 ++
 3 files changed, 52 insertions(+)
 create mode 100644 doc/hooks/verifyDesktopItemsHook.section.md

diff --git a/doc/hooks/verifyDesktopItemsHook.section.md b/doc/hooks/verifyDesktopItemsHook.section.md
new file mode 100644
index 000000000000..1ea8d56fbcd4
--- /dev/null
+++ b/doc/hooks/verifyDesktopItemsHook.section.md
@@ -0,0 +1,46 @@
+# verifyDesktopItemsHook {#verifydesktopitemshook}
+
+The `verifyDesktopItemsHook` derivation adds `verifyDesktopItemsPhase` to the [`preInstallCheckHooks`](#ssec-installCheck-phase),
+which finds all desktop files in the bin output and verifies both their general syntax, and that the references resources exist.
+It can be used in any package that installs desktop items, to ensure that the desktop entry will work correctly when installed on a user's system.
+
+The hook runs in `installCheckPhase`, requiring `doInstallCheck` is enabled for the hook to take effect:
+
+```nix
+{
+  lib,
+  stdenv,
+  copyDesktopItems,
+  verifyDesktopItemsHook,
+  # ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  # ...
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ verifyDesktopItemsHook ];
+
+  # ...
+})
+```
+
+Note that for [`buildPythonPackage`](#buildpythonpackage-function) and [`buildPythonApplication`](#buildpythonapplication-function), `doInstallCheck` is enabled by default.
+
+Only the bin output's `share/applications` directory is scanned for desktop files.
+If no desktop files are found, the hook is basically a no-op.
+
+For each desktop file found:
+
+- `desktop-file-validate` is run on it.
+- The `Exec` and `TryExec` commands are checked to exist, either as an absolute path, or in `bin` or `sbin` of the bin output.
+- The `Icon` is checked to exist. It should be either of the following:
+  - An absolute path to an icon file.
+  - The name of one of the standard icons in the [Icon Naming Specification](https://specifications.freedesktop.org/icon-naming/latest#names).
+  - The name of an icon in `share/pixmaps` or `share/icons` of any output.
+    The corresponding file must use one of the extensions allowed by the [Icon Theme Specification](https://specifications.freedesktop.org/icon-theme/latest/#directory_layout): `.png`, `.svg`, `.xpm`.
+
+The variables that this phase controls are:
+
+- `dontVerifyDesktopItems`: Disable adding this hook to the [`preInstallCheckHooks`](#ssec-installCheck-phase).
+- `verifyDesktopItemsSkip`: A list of desktop file names (e.g. `myapp.desktop`) to skip verification for.
diff --git a/doc/nav.json b/doc/nav.json
index 6ad379a6f9e0..1dfbe9deb8d0 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -340,6 +340,9 @@
             {
               "file": "hooks/validatePkgConfig.section.md"
             },
+            {
+              "file": "hooks/verifyDesktopItemsHook.section.md"
+            },
             {
               "file": "hooks/versionCheckHook.section.md"
             },
diff --git a/doc/redirects.json b/doc/redirects.json
index a36ac7fdf522..d4cd1e5c9ad1 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1152,6 +1152,9 @@
   "tar-files": [
     "index.html#tar-files"
   ],
+  "verifydesktopitemshook": [
+    "index.html#verifydesktopitemshook"
+  ],
   "writableTmpDirAsHomeHook": [
     "index.html#writableTmpDirAsHomeHook"
   ],
