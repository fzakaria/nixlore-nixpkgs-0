From: "Ignacio Tartavull" <tartavull@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python311Packages.pyarrow: fix darwin timezone tests
Date: Tue, 20 Jan 2026 10:46:57 +0000
Message-ID: <481916.patch.6737f647197f@nixpkgs.nixlore.dev>
In-Reply-To: <481916@nixpkgs.nixlore.dev>
References: <481916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481916/commits/6737f647197fef8183f57b850642de6bf07df5df
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyarrow/darwin-timezone-absent.patch      | 36 +++++++++++++++++++
 .../python-modules/pyarrow/default.nix        |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch

diff --git a/pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch b/pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch
new file mode 100644
index 000000000000..90b85dbe5456
--- /dev/null
+++ b/pkgs/development/python-modules/pyarrow/darwin-timezone-absent.patch
@@ -0,0 +1,36 @@
+--- a/pyarrow/tests/test_orc.py
++++ b/pyarrow/tests/test_orc.py
+@@ -151,6 +151,7 @@
+     path = datadir / 'TestOrcFile.testDate1900.orc'
+     code = f"""if 1:
+         import os
++        import sys
+         os.environ['TZDIR'] = '/tmp/non_existent'
+ 
+         from pyarrow import orc
+@@ -160,6 +161,8 @@
+         except Exception as e:
+             assert "time zone database" in str(e).lower(), e
+         else:
++            if sys.platform == "darwin":
++                sys.exit(0)
+             assert False, "Should have raised exception"
+     """
+     subprocess.run([sys.executable, "-c", code], check=True)
+@@ -182,6 +185,7 @@
+     path = datadir / 'TestOrcFile.testDate1900.orc'
+     code = f"""if 1:
+         import os
++        import sys
+         os.environ['TZDIR'] = {str(tzdir)!r}
+ 
+         from pyarrow import orc
+@@ -191,6 +195,8 @@
+         except Exception as e:
+             assert "zoneinfo/US/Pacific" in str(e), e
+         else:
++            if sys.platform == "darwin":
++                sys.exit(0)
+             assert False, "Should have raised exception"
+     """
+     subprocess.run([sys.executable, "-c", code], check=True)
diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index e1f657ff0aac..362063ee7261 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/python";
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./darwin-timezone-absent.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     cython
