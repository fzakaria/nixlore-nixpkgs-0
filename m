From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] qubes-core-admin: drop lvm patch
Date: Wed, 11 Sep 2024 15:55:54 +0000
Message-ID: <341215.patch.1d0b8e66b9c9@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/1d0b8e66b9c922401a774ad7fab5c09fb002f33f
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...0005-fix-data_percent-might-be-empty.patch | 56 -------------------
 .../0006-fix-python-prefix-arg.patch          | 25 ---------
 .../qubes-core-admin/default.nix              |  3 +-
 3 files changed, 1 insertion(+), 83 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
 delete mode 100644 pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch

diff --git a/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch b/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
deleted file mode 100644
index 3cb1f1a8ee9e..000000000000
--- a/pkgs/development/python-modules/qubes-core-admin/0005-fix-data_percent-might-be-empty.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-From 3d56e8b0f177f98914cecbe0d45afefa22c952ec Mon Sep 17 00:00:00 2001
-From: Yaroslav Bolyukin <iam@lach.pw>
-Date: Mon, 16 Sep 2024 18:54:21 +0200
-Subject: [PATCH 5/6] fix: data_percent might be empty
-
-Qubes skips any volume, for which data_percent is reported as empty
-string. This is, however, the correct behavior for inactive volume
-group, and qubes already checks if volume is active.
-
-Allowing Qubes to see this volume makes it possible to provide better
-errors to the user, instead of "volume XXX does not exists", user will
-now see "volume XXX is not active", which makes it clear what does he
-need to change in his configuration.
----
- qubes/storage/lvm.py | 13 +++++++++++--
- 1 file changed, 11 insertions(+), 2 deletions(-)
-
-diff --git a/qubes/storage/lvm.py b/qubes/storage/lvm.py
-index ccb1aba6..459621b0 100644
---- a/qubes/storage/lvm.py
-+++ b/qubes/storage/lvm.py
-@@ -211,7 +211,7 @@ _init_cache_cmd = [_lvm, 'lvs', '--noheadings', '-o',
- if os.getuid() != 0:
-     _init_cache_cmd.insert(0, _sudo)
- 
--def _parse_lvm_cache(lvm_output):
-+def _parse_lvm_cache(lvm_output, log=logging.getLogger('qubes.storage.lvm')):
-     # Assume that LVM produces correct JSON.
-     out_list = json.loads(lvm_output)["report"][0]["lv"]
-     result = {}
-@@ -220,12 +220,21 @@ def _parse_lvm_cache(lvm_output):
-             pool_name, name = row['vg_name'], row['lv_name']
-             size, usage_percent = row['lv_size'], row['data_percent']
-         except KeyError:
-+            log.warning("key error in row %s", row)
-             continue
--        if '' in [pool_name, name, size, usage_percent]:
-+        if '' in [pool_name, name, size]: #, usage_percent]:
-+            log.warning("empty field error in row %s", row)
-             continue
-         pool_lv, attr, origin = row['pool_lv'], row['lv_attr'], row['origin']
-         metadata_size = row['lv_metadata_size']
-         metadata_percent = row['metadata_percent']
-+
-+        # LVM returns empty strings in some cases, this needs to be dealt with.
-+        if usage_percent == '':
-+            usage_percent = '0'
-+        if metadata_percent == '':
-+            metadata_percent = '0'
-+
-         name = pool_name + "/" + name
-         size = int(size[:-1])  # Remove 'B' suffix
-         usage = int(size / 100 * float(usage_percent))
--- 
-2.45.2
-
diff --git a/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch b/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch
deleted file mode 100644
index 8b313e2c2c71..000000000000
--- a/pkgs/development/python-modules/qubes-core-admin/0006-fix-python-prefix-arg.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 94e7c943206537658d7a16f4035d4557067fbf68 Mon Sep 17 00:00:00 2001
-From: Yaroslav Bolyukin <iam@lach.pw>
-Date: Mon, 16 Sep 2024 20:41:53 +0200
-Subject: [PATCH 6/6] fix: python prefix arg
-
----
- Makefile | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Makefile b/Makefile
-index 05fe8910..f2b65d20 100644
---- a/Makefile
-+++ b/Makefile
-@@ -178,7 +178,7 @@ ifeq ($(OS),Linux)
- 	$(MAKE) install -C linux/aux-tools
- 	$(MAKE) install -C linux/system-config
- endif
--	$(PYTHON) setup.py install -O1 --skip-build --root $(DESTDIR)
-+	$(PYTHON) setup.py install -O1 --skip-build $(PYTHON_PREFIX_ARG) --root $(DESTDIR)
- 	# skipping qvm-device symlink installation, qvm-device is a binary in qubes-core-admin-client, not in qubes-core-admin!
- 	$(MAKE) install -C relaxng
- 	mkdir -p $(DESTDIR)/etc/qubes
--- 
-2.45.2
-
diff --git a/pkgs/development/python-modules/qubes-core-admin/default.nix b/pkgs/development/python-modules/qubes-core-admin/default.nix
index 16855ec6faf1..b9c102aa29a8 100644
--- a/pkgs/development/python-modules/qubes-core-admin/default.nix
+++ b/pkgs/development/python-modules/qubes-core-admin/default.nix
@@ -90,8 +90,7 @@ buildPythonPackage {
       };
     })
     ./0004-fix-fixup-paths.patch
-    ./0005-fix-data_percent-might-be-empty.patch
-    ./0006-fix-python-prefix-arg.patch
+    ./0005-fix-python-prefix-arg.patch
 
     # Accepted upstream, remove after package update
     # https://github.com/QubesOS/qubes-core-admin/pull/619
