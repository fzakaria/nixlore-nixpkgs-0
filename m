From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.quickjs: fix build/test for quickjs 2026-06-04
Date: Mon, 27 Jul 2026 19:04:19 +0000
Message-ID: <546391.patch.ad38bb1b38fd@nixpkgs.nixlore.dev>
In-Reply-To: <546391@nixpkgs.nixlore.dev>
References: <546391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546391/commits/ad38bb1b38fdc1991af00c9b97313e8ebdcdcf9a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/545059#pullrequestreview-4773650921

Assisted-by: Claude
(cherry picked from commit 13bee6d6ed6cfe666b4aabecddf551f6205a2883)
---
 ...pdate-for-QuickJS-2026-06-04-release.patch | 20 +++++++++++++++++++
 .../python-modules/quickjs/default.nix        |  6 +++++-
 2 files changed, 25 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch

diff --git a/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch b/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch
new file mode 100644
index 000000000000..fde39064e8c2
--- /dev/null
+++ b/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch
@@ -0,0 +1,20 @@
+--- a/test_quickjs.py
++++ b/test_quickjs.py
+@@ -119,7 +119,7 @@
+         """
+         self.context.eval(code)
+         self.context.set_memory_limit(1000)
+-        with self.assertRaisesRegex(quickjs.JSException, "null"):
++        with self.assertRaisesRegex(quickjs.JSException, "out of memory"):
+             self.context.eval(code)
+         self.context.set_memory_limit(1000000)
+         self.context.eval(code)
+@@ -508,7 +508,7 @@
+         """)
+
+         self.assertEqual(f(100), 100)
+-        limit = 1500
++        limit = 3000
+         with self.assertRaises(quickjs.StackOverflow):
+             f(limit)
+         f.set_max_stack_size(2000 * limit)
diff --git a/pkgs/development/python-modules/quickjs/default.nix b/pkgs/development/python-modules/quickjs/default.nix
index 1d5726bee259..3be0bd06a147 100644
--- a/pkgs/development/python-modules/quickjs/default.nix
+++ b/pkgs/development/python-modules/quickjs/default.nix
@@ -24,7 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-nLloXJWOuaK/enZfwXJI94IcsAMYrkBtG4i3gmxuhfw=";
   };
 
-  patches = [ ./0001-Update-for-QuickJS-2025-04-26-release.patch ];
+  patches = [
+    ./0001-Update-for-QuickJS-2025-04-26-release.patch
+    # Refreshes two stale resource-limit test expectations for the newer quickjs nixpkgs de-vendors
+    ./0002-Update-for-QuickJS-2026-06-04-release.patch
+  ];
 
   # Upstream uses Git submodules; let's de-vendor and use Nix, so that we gain security fixes like
   # https://github.com/NixOS/nixpkgs/pull/407469
