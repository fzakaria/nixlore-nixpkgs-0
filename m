From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] home-assistant: fix syrupy 5.5 compat
Date: Mon, 13 Jul 2026 09:36:40 +0000
Message-ID: <541370.patch.3adee824b28a@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/3adee824b28a976c24723bc113278e8848df52b7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix       |  3 +++
 .../patches/syrupy-5.5-compat.patch           | 22 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index cb5d580a01db..f38d8ee5d3e9 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -332,6 +332,9 @@ python3Packages.buildPythonApplication rec {
 
     # https://github.com/home-assistant/core/pull/172893
     ./patches/pyjwt-2.13-compat.patch
+
+    # remove is_xdist_controller usage
+    ./patches/syrupy-5.5-compat.patch
   ];
 
   postPatch = ''
diff --git a/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch b/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch
new file mode 100644
index 000000000000..a57929bef17d
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/syrupy-5.5-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/tests/syrupy.py b/tests/syrupy.py
+index a8779963109..0b4c009d59c 100644
+--- a/tests/syrupy.py
++++ b/tests/syrupy.py
+@@ -18,7 +18,7 @@ from syrupy.location import PyTestLocation
+ from syrupy.report import SnapshotReport
+ from syrupy.session import ItemStatus, SnapshotSession
+ from syrupy.types import PropertyFilter, PropertyMatcher, PropertyPath, SerializableData
+-from syrupy.utils import is_xdist_controller, is_xdist_worker
++from syrupy.utils import is_xdist_worker
+ import voluptuous as vol
+ import voluptuous_serialize
+ 
+@@ -406,8 +406,6 @@ def override_syrupy_finish(self: SnapshotSession) -> int:
+                 indent=2,
+             )
+         return exitstatus
+-    if is_xdist_controller():
+-        return exitstatus
+ 
+     if needs_xdist_merge:
+         worker_count = None
