From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inkex: Apply patch to fix binary DXF parsing on big-endian
Date: Sun, 19 Apr 2026 13:32:04 +0000
Message-ID: <511396.patch.9f327470dce4@nixpkgs.nixlore.dev>
In-Reply-To: <511396@nixpkgs.nixlore.dev>
References: <511396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511396/commits/9f327470dce404b8ada3a731190e66623a706b4e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...ary-dxf-double-parsing-on-big-endian.patch | 30 +++++++++++++++++++
 .../python-modules/inkex/default.nix          |  4 +++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/inkex/1001-dxf-fix-binary-dxf-double-parsing-on-big-endian.patch

diff --git a/pkgs/development/python-modules/inkex/1001-dxf-fix-binary-dxf-double-parsing-on-big-endian.patch b/pkgs/development/python-modules/inkex/1001-dxf-fix-binary-dxf-double-parsing-on-big-endian.patch
new file mode 100644
index 000000000000..67bf2ba99022
--- /dev/null
+++ b/pkgs/development/python-modules/inkex/1001-dxf-fix-binary-dxf-double-parsing-on-big-endian.patch
@@ -0,0 +1,30 @@
+From 7e103db5e99a82751361d4e9fa926200315bd9d3 Mon Sep 17 00:00:00 2001
+From: Amaan Qureshi <git@amaanq.com>
+Date: Fri, 20 Mar 2026 21:56:15 -0400
+Subject: [PATCH] dxf: fix binary DXF double parsing on big-endian
+
+struct.unpack("d") uses native byte order, but the DXF binary format
+is always little-endian. All other fields in the parser already use '<'
+for little-endian. Without this fix, double-precision coordinates are
+byte-swapped on big-endian hosts, producing garbage values that cascade
+into empty SVG transforms and ValueErrors.
+---
+ dxf_input.py | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/share/extensions/dxf_input.py b/share/extensions/dxf_input.py
+index 3f5ce96d..17f62034 100644
+--- a/share/extensions/dxf_input.py
++++ b/share/extensions/dxf_input.py
+@@ -1336,7 +1336,7 @@ class DxfInput(inkex.InputExtension):
+                     or 460 <= key <= 469
+                     or 1010 <= key <= 1059
+                 ):
+-                    value = struct.unpack("d", stream.read(8))[0]
++                    value = struct.unpack("<d", stream.read(8))[0]
+                 elif (
+                     60 <= key <= 79
+                     or 170 <= key <= 179
+-- 
+GitLab
+
diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index 0ea95ed65750..e3633c2c536d 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage {
       stripLen = 1;
       extraPrefix = "share/extensions/";
     })
+
+    # Fix binary DXF parsing on big-endian
+    # https://gitlab.com/inkscape/extensions/-/merge_requests/721
+    ./1001-dxf-fix-binary-dxf-double-parsing-on-big-endian.patch
   ];
 
   build-system = [ poetry-core ];
