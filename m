From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] spoofer-gui: migrate to by-name
Date: Tue, 09 Jun 2026 01:25:01 +0000
Message-ID: <529731.patch.6baa82facdcc@nixpkgs.nixlore.dev>
In-Reply-To: <529731@nixpkgs.nixlore.dev>
References: <529731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529731/commits/6baa82facdcc22b6b63c8da1e191a690ab3cdb85
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spoofer-gui/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix         |  5 -----
 2 files changed, 11 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/sp/spoofer-gui/package.nix

diff --git a/pkgs/by-name/sp/spoofer-gui/package.nix b/pkgs/by-name/sp/spoofer-gui/package.nix
new file mode 100644
index 000000000000..a8267764abb9
--- /dev/null
+++ b/pkgs/by-name/sp/spoofer-gui/package.nix
@@ -0,0 +1,11 @@
+{
+  spoofer,
+  ...
+}@args:
+
+spoofer.override (
+  {
+    withGUI = true;
+  }
+  // removeAttrs args [ "spoofer" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 854e0119c3ac..58ecd135c2cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5543,11 +5543,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  spoofer-gui = callPackage ../tools/networking/spoofer {
-    withGUI = true;
-    protobuf = protobuf_21;
-  };
-
   sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
 
   sqlmap = with python3Packages; toPythonApplication sqlmap;
