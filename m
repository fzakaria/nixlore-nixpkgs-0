From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind-light: migrate override wrapper to by-name
Date: Sun, 08 Nov 2026 14:35:02 +0000
Message-ID: <584962.patch.299814b9c135@nixpkgs.nixlore.dev>
In-Reply-To: <584962@nixpkgs.nixlore.dev>
References: <584962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584962/commits/299814b9c135780a5df69c4cce576b8c88b7a70a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/valgrind-light/package.nix | 9 +++++++++
 pkgs/top-level/all-packages.nix            | 6 ------
 2 files changed, 9 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/va/valgrind-light/package.nix

diff --git a/pkgs/by-name/va/valgrind-light/package.nix b/pkgs/by-name/va/valgrind-light/package.nix
new file mode 100644
index 000000000000..106bcc1ab815
--- /dev/null
+++ b/pkgs/by-name/va/valgrind-light/package.nix
@@ -0,0 +1,9 @@
+{
+  valgrind,
+}:
+
+(valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
+  meta = oldAttrs.meta // {
+    description = "${oldAttrs.meta.description} (without GDB)";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 004ebed33d9d..ecd1642da365 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5072,12 +5072,6 @@ with pkgs;
 
   gdbHostCpuOnly = gdb.override { hostCpuOnly = true; };
 
-  valgrind-light = (valgrind.override { gdb = null; }).overrideAttrs (oldAttrs: {
-    meta = oldAttrs.meta // {
-      description = "${oldAttrs.meta.description} (without GDB)";
-    };
-  });
-
   vcpkg-tool-unwrapped = vcpkg-tool.override { doWrap = false; };
 
   wild =
