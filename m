From: "ennnvy" <nv@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qasync: add patch to fix Python 3.14 running loop incompatibility
Date: Mon, 14 Sep 2026 06:41:59 +0000
Message-ID: <563108.patch.2f82b38ec800@nixpkgs.nixlore.dev>
In-Reply-To: <563108@nixpkgs.nixlore.dev>
References: <563108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563108/commits/2f82b38ec80049fe754225497332614afe9bea27
X-GitHub-Login: ennnnnvy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qasync/default.nix          |  5 +++++
 .../fix-python314-loop-incompatibility.patch   | 18 ++++++++++++++++++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/qasync/fix-python314-loop-incompatibility.patch

diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index 47f36aca596d..a434cb959674 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-eQJ1Yszl95IycggSyWcD3opAO1rfBdNp14y8eHDMJY4=";
   };
 
+  patches = [
+    # See https://github.com/CabbageDevelopment/qasync/issues/176
+    ./fix-python314-loop-incompatibility.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "uv_build>=0.8.3,<0.9.0" uv_build
diff --git a/pkgs/development/python-modules/qasync/fix-python314-loop-incompatibility.patch b/pkgs/development/python-modules/qasync/fix-python314-loop-incompatibility.patch
new file mode 100644
index 000000000000..15bcad3affce
--- /dev/null
+++ b/pkgs/development/python-modules/qasync/fix-python314-loop-incompatibility.patch
@@ -0,0 +1,18 @@
+diff --git a/src/qasync/__init__.py b/src/qasync/__init__.py
+index d35a5ee..b3554da 100644
+--- a/src/qasync/__init__.py
++++ b/src/qasync/__init__.py
+@@ -430,9 +430,11 @@
+             self.run_forever()
+         finally:
+             future.remove_done_callback(stop)
+-        self.__app.eventDispatcher().processEvents(
+-            AllEvents
+-        )  # run loop one last time to process all the events
++        asyncio.events._set_running_loop(self)
++        try:
++            self.__app.eventDispatcher().processEvents(AllEvents)
++        finally:
++            asyncio.events._set_running_loop(None)
+         if not future.done():
+             raise RuntimeError("Event loop stopped before Future completed.")
\ No newline at end of file
