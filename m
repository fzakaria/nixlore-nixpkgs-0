From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/73] home-assistant: hide install method deprecation
Date: Wed, 06 May 2026 16:42:01 +0000
Message-ID: <517365.patch.656aacd913b9@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/656aacd913b98869863347ed139590a95d987379
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We would not get this warning if we were running in a virtualenv. But we
are composing a PYTHONPATH which is similar enough to a virtualenv that
I don't fear runniing out of support.
---
 pkgs/servers/home-assistant/default.nix         |  3 +++
 .../patches/pythonpath-is-a-venv.patch          | 17 +++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/home-assistant/patches/pythonpath-is-a-venv.patch

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index d130ea72f35b..7d45bac44947 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -311,6 +311,9 @@ python.pkgs.buildPythonApplication rec {
     # Copy default blueprints without preserving permissions
     ./patches/default-blueprint-permissions.patch
 
+    # No scaring our users about not running in a docker or a venv
+    ./patches/pythonpath-is-a-venv.patch
+
     # Patch path to ffmpeg binary
     (replaceVars ./patches/ffmpeg-path.patch {
       ffmpeg = "${lib.getExe ffmpeg-headless}";
diff --git a/pkgs/servers/home-assistant/patches/pythonpath-is-a-venv.patch b/pkgs/servers/home-assistant/patches/pythonpath-is-a-venv.patch
new file mode 100644
index 000000000000..7b64ce9f74c2
--- /dev/null
+++ b/pkgs/servers/home-assistant/patches/pythonpath-is-a-venv.patch
@@ -0,0 +1,17 @@
+diff --git a/homeassistant/util/package.py b/homeassistant/util/package.py
+index 21149f43cb2..faf3cdbd31d 100644
+--- a/homeassistant/util/package.py
++++ b/homeassistant/util/package.py
+@@ -32,8 +32,10 @@ class InstalledPackage(TypedDict):
+ def is_virtual_env() -> bool:
+     """Return if we run in a virtual environment."""
+     # Check supports venv && virtualenv
+-    return getattr(sys, "base_prefix", sys.prefix) != sys.prefix or hasattr(
+-        sys, "real_prefix"
++    return (
++        getattr(sys, "base_prefix", sys.prefix) != sys.prefix
++        or hasattr(sys, "real_prefix")
++        or "PYTHONPATH" in os.environ
+     )
+ 
+ 
