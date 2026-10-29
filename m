From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python3Packages.apscheduler: fix test failure
Date: Thu, 29 Oct 2026 06:09:08 +0000
Message-ID: <580394.patch.b50cd6f860d5@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/b50cd6f860d5a24921529226f4db521775bc7555
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/apscheduler/default.nix            |  5 +++++
 .../python-modules/apscheduler/pytz-offset.patch      | 11 +++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/python-modules/apscheduler/pytz-offset.patch

diff --git a/pkgs/development/python-modules/apscheduler/default.nix b/pkgs/development/python-modules/apscheduler/default.nix
index 0d03b1775976..44da12316b1c 100644
--- a/pkgs/development/python-modules/apscheduler/default.nix
+++ b/pkgs/development/python-modules/apscheduler/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-AhVlACRg0Xwy9XmFRl29of5uM2aJa5Gv2SzFuJXVCpE=";
   };
 
+  patches = [
+    # unclear how apscheduler could ever work since _offset has been removed from pytz for ages
+    ./pytz-offset.patch
+  ];
+
   postPatch = ''
     sed -i "/addopts/d" pyproject.toml
   '';
diff --git a/pkgs/development/python-modules/apscheduler/pytz-offset.patch b/pkgs/development/python-modules/apscheduler/pytz-offset.patch
new file mode 100644
index 000000000000..f05f8087a9b9
--- /dev/null
+++ b/pkgs/development/python-modules/apscheduler/pytz-offset.patch
@@ -0,0 +1,11 @@
+--- a/src/apscheduler/util.py	1970-01-01 01:00:01.000000000 +0100
++++ b/src/apscheduler/util.py	2026-11-02 01:03:59.743158612 +0100
+@@ -115,7 +115,7 @@
+             if obj.zone:
+                 return ZoneInfo(obj.zone)
+ 
+-            return timezone(obj._offset)
++            return timezone(obj._utcoffset)
+ 
+         return obj
+ 
