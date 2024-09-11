From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] qubes-core-admin: fixup missing patch
Date: Wed, 11 Sep 2024 15:56:00 +0000
Message-ID: <341215.patch.19915ebb28f3@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215/commits/19915ebb28f3f79ddd3b18b7bf22af1ac9c4fc88
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0005-fix-python-prefix-arg.patch          | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/qubes-core-admin/0005-fix-python-prefix-arg.patch

diff --git a/pkgs/development/python-modules/qubes-core-admin/0005-fix-python-prefix-arg.patch b/pkgs/development/python-modules/qubes-core-admin/0005-fix-python-prefix-arg.patch
new file mode 100644
index 000000000000..8b313e2c2c71
--- /dev/null
+++ b/pkgs/development/python-modules/qubes-core-admin/0005-fix-python-prefix-arg.patch
@@ -0,0 +1,25 @@
+From 94e7c943206537658d7a16f4035d4557067fbf68 Mon Sep 17 00:00:00 2001
+From: Yaroslav Bolyukin <iam@lach.pw>
+Date: Mon, 16 Sep 2024 20:41:53 +0200
+Subject: [PATCH 6/6] fix: python prefix arg
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index 05fe8910..f2b65d20 100644
+--- a/Makefile
++++ b/Makefile
+@@ -178,7 +178,7 @@ ifeq ($(OS),Linux)
+ 	$(MAKE) install -C linux/aux-tools
+ 	$(MAKE) install -C linux/system-config
+ endif
+-	$(PYTHON) setup.py install -O1 --skip-build --root $(DESTDIR)
++	$(PYTHON) setup.py install -O1 --skip-build $(PYTHON_PREFIX_ARG) --root $(DESTDIR)
+ 	# skipping qvm-device symlink installation, qvm-device is a binary in qubes-core-admin-client, not in qubes-core-admin!
+ 	$(MAKE) install -C relaxng
+ 	mkdir -p $(DESTDIR)/etc/qubes
+-- 
+2.45.2
+
