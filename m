From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/44] i3-rounded: migrate to by-name
Date: Wed, 18 Feb 2026 16:32:55 +0000
Message-ID: <491803.patch.5f6f6af83d99@nixpkgs.nixlore.dev>
In-Reply-To: <491803@nixpkgs.nixlore.dev>
References: <491803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491803/commits/5f6f6af83d994b4c3ba77d09492c2884830ee81d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/i3/rounded.nix            | 31 -------------------
 pkgs/by-name/i3/i3-rounded/package.nix        | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/i3/rounded.nix
 create mode 100644 pkgs/by-name/i3/i3-rounded/package.nix

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
deleted file mode 100644
index d8acbc93889b..000000000000
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  fetchFromGitHub,
-  lib,
-  i3,
-  pcre,
-}:
-
-i3.overrideAttrs (oldAttrs: {
-  pname = "i3-rounded";
-  version = "4.21.1";
-
-  src = fetchFromGitHub {
-    owner = "LinoBigatti";
-    repo = "i3-rounded";
-    rev = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";
-    sha256 = "0y7m1s1y8f9vgkp7byi33js8n4rigiykd71s936i5d4rwlzrxiwm";
-  };
-
-  buildInputs = oldAttrs.buildInputs ++ [ pcre ];
-
-  # Some tests are failing.
-  doCheck = false;
-
-  meta = {
-    description = "Fork of i3-gaps that adds rounding to window corners";
-    homepage = "https://github.com/LinoBigatti/i3-rounded";
-    maintainers = with lib.maintainers; [ marsupialgutz ];
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/i3/i3-rounded/package.nix b/pkgs/by-name/i3/i3-rounded/package.nix
new file mode 100644
index 000000000000..d8acbc93889b
--- /dev/null
+++ b/pkgs/by-name/i3/i3-rounded/package.nix
@@ -0,0 +1,31 @@
+{
+  fetchFromGitHub,
+  lib,
+  i3,
+  pcre,
+}:
+
+i3.overrideAttrs (oldAttrs: {
+  pname = "i3-rounded";
+  version = "4.21.1";
+
+  src = fetchFromGitHub {
+    owner = "LinoBigatti";
+    repo = "i3-rounded";
+    rev = "524c9f7b50f8c540b2ae3480b242c30d8775f98e";
+    sha256 = "0y7m1s1y8f9vgkp7byi33js8n4rigiykd71s936i5d4rwlzrxiwm";
+  };
+
+  buildInputs = oldAttrs.buildInputs ++ [ pcre ];
+
+  # Some tests are failing.
+  doCheck = false;
+
+  meta = {
+    description = "Fork of i3-gaps that adds rounding to window corners";
+    homepage = "https://github.com/LinoBigatti/i3-rounded";
+    maintainers = with lib.maintainers; [ marsupialgutz ];
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35c9f2d61070..60b8aa3ed771 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9505,8 +9505,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  i3-rounded = callPackage ../applications/window-managers/i3/rounded.nix { };
-
   i3-balance-workspace =
     python3Packages.callPackage ../applications/window-managers/i3/balance-workspace.nix
       { };
