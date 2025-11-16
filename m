From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] handheld-daemon: 4.0.1 -> 4.1.1
Date: Sun, 16 Nov 2025 03:01:21 +0000
Message-ID: <462123.patch.2301f1f2dee7@nixpkgs.nixlore.dev>
In-Reply-To: <462123@nixpkgs.nixlore.dev>
References: <462123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462123/commits/2301f1f2dee7d510c0fdfe4897977e7e1ce27ff5
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index baa8c822db25..d755746ad493 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -16,14 +16,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "handheld-daemon";
-  version = "4.0.1";
+  version = "4.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hhd-dev";
     repo = "hhd";
     tag = "v${version}";
-    hash = "sha256-31fxfId6jkkNDX2PT14WtgIQsaAiPG0xc0J38jDFvs8=";
+    hash = "sha256-Lh9rilpdx+njikVDftFAeA5HWgWQwgfnzocT/nSO2NU=";
   };
 
   # Handheld-daemon runs some selinux-related utils which are not in nixpkgs.
@@ -76,8 +76,6 @@ python3Packages.buildPythonApplication rec {
 
     substituteInPlace src/adjustor/core/acpi.py \
       --replace-fail '"modprobe"' '"${lib.getExe' kmod "modprobe"}"'
-    substituteInPlace src/adjustor/fuse/utils.py \
-      --replace-fail 'f"mount' 'f"${lib.getExe' util-linux "mount"}'
   '';
 
   build-system = with python3Packages; [
