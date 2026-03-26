From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 62.0 -> 63.2
Date: Thu, 26 Mar 2026 20:29:38 +0000
Message-ID: <503842.patch.dfbf172015cc@nixpkgs.nixlore.dev>
In-Reply-To: <503842@nixpkgs.nixlore.dev>
References: <503842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503842/commits/dfbf172015cce3f52877ff2742a0a6d047816cb7
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix |  5 ++--
 .../bo/bottles-unwrapped/terminal.patch       | 29 -------------------
 2 files changed, 2 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/bo/bottles-unwrapped/terminal.patch

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index fc1c08efcde3..a5b1153baeb7 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -32,20 +32,19 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "62.0";
+  version = "63.2";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-UqK5ULFgNPe9r2xFolU1R5LnlD3kLgBK0qGl48elEwM=";
+    hash = "sha256-cBqKUf96BLYyVD8onkvejL7pcxYrVCnhjhhT9FSwuNo=";
   };
 
   patches = [
     ./vulkan_icd.patch
     ./redirect-bugtracker.patch
     ./remove-flatpak-check.patch
-    ./terminal.patch # Needed for `Launch with Terminal`
   ]
   ++ (
     if removeWarningPopup then
diff --git a/pkgs/by-name/bo/bottles-unwrapped/terminal.patch b/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
deleted file mode 100644
index 6b77b7b49850..000000000000
--- a/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/bottles/backend/utils/terminal.py b/bottles/backend/utils/terminal.py
-index 943cface..1f67822e 100644
---- a/bottles/backend/utils/terminal.py
-+++ b/bottles/backend/utils/terminal.py
-@@ -132,21 +132,21 @@ class TerminalUtils:
-                 full_cmd = f"{template} {palette} {cmd_for_shell}"
- 
-         elif term_bin == "xfce4-terminal":
--            cmd_for_shell = shlex.quote(f"sh -c {command}")
-+            cmd_for_shell = f"sh -c {command}"
-             try:
-                 full_cmd = template % cmd_for_shell
-             except Exception:
-                 full_cmd = f"{template} {cmd_for_shell}"
- 
-         elif term_bin in ["kitty", "foot", "konsole", "gnome-terminal", "wezterm"]:
--            cmd_for_shell = shlex.quote(f"sh -c {command}")
-+            cmd_for_shell = f"sh -c {command}"
-             try:
-                 full_cmd = template % cmd_for_shell
-             except Exception:
-                 full_cmd = f"{template} {cmd_for_shell}"
- 
-         else:
--            cmd_for_shell = shlex.quote(f"bash -c {command}")
-+            cmd_for_shell = f"sh -c {command}"
-             try:
-                 full_cmd = template % cmd_for_shell
-             except Exception:
