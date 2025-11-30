From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bottles-unwrapped: 52.1 -> 60.1
Date: Sun, 30 Nov 2025 01:47:40 +0000
Message-ID: <466447.patch.bf1cc1bde851@nixpkgs.nixlore.dev>
In-Reply-To: <466447@nixpkgs.nixlore.dev>
References: <466447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466447/commits/bf1cc1bde851cf315e95419beb66b100b10ed714
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a66fa14050f28665ec7eafc514f379fa1d8405e8)
---
 pkgs/by-name/bo/bottles-unwrapped/package.nix    |  5 +++--
 pkgs/by-name/bo/bottles-unwrapped/terminal.patch | 13 +++++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/bo/bottles-unwrapped/terminal.patch

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index 181cd0efb4a6..50008f517427 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -32,19 +32,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bottles-unwrapped";
-  version = "52.1";
+  version = "60.1";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = version;
-    hash = "sha256-KRSFljHUB5JEk2saCb0voIukekeUSySinBICBrzY9eQ=";
+    hash = "sha256-d9nRT6AvFxnhI/theJtPg79EdmA+9UFS4OWDlkV03sA=";
   };
 
   patches = [
     ./vulkan_icd.patch
     ./redirect-bugtracker.patch
     ./remove-flatpak-check.patch
+    ./terminal.patch # Needed for `Launch with Terminal`
   ]
   ++ (
     if removeWarningPopup then
diff --git a/pkgs/by-name/bo/bottles-unwrapped/terminal.patch b/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
new file mode 100644
index 000000000000..42d58518f839
--- /dev/null
+++ b/pkgs/by-name/bo/bottles-unwrapped/terminal.patch
@@ -0,0 +1,13 @@
+diff --git a/bottles/backend/utils/terminal.py b/bottles/backend/utils/terminal.py
+index 1f28e093..cca8018a 100644
+--- a/bottles/backend/utils/terminal.py
++++ b/bottles/backend/utils/terminal.py
+@@ -138,7 +138,7 @@ class TerminalUtils:
+                 full_cmd = f"{template} {cmd_for_shell}"
+
+         elif term_bin in ["kitty", "foot", "konsole", "gnome-terminal"]:
+-            cmd_for_shell = shlex.quote(f"sh -c {command}")
++            cmd_for_shell = f"sh -c {command}"
+             try:
+                 full_cmd = template % cmd_for_shell
+             except Exception:
