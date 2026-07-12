From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sqlalchemy_1_3: fix build on Python 3.14
Date: Sun, 12 Jul 2026 12:29:43 +0000
Message-ID: <541030.patch.c837b5bb5dfe@nixpkgs.nixlore.dev>
In-Reply-To: <541030@nixpkgs.nixlore.dev>
References: <541030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541030/commits/c837b5bb5dfedf78e2999f7d63958d91e5bfd332
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../development/python-modules/sqlalchemy/1_3.nix |  5 +++++
 .../sqlalchemy/python-3.14-event-loop.patch       | 15 +++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlalchemy/python-3.14-event-loop.patch

diff --git a/pkgs/development/python-modules/sqlalchemy/1_3.nix b/pkgs/development/python-modules/sqlalchemy/1_3.nix
index b57cd123a030..fd728b6c6106 100644
--- a/pkgs/development/python-modules/sqlalchemy/1_3.nix
+++ b/pkgs/development/python-modules/sqlalchemy/1_3.nix
@@ -37,6 +37,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6qAjyqMVrugABHssAQuql3z1YHTAOSm5hARJuJXJJvo=";
   };
 
+  patches = [
+    # Python 3.14 no longer creates an event loop implicitly
+    ./python-3.14-event-loop.patch
+  ];
+
   postPatch = ''
     sed -i '/tag_build = dev/d' setup.cfg
   '';
diff --git a/pkgs/development/python-modules/sqlalchemy/python-3.14-event-loop.patch b/pkgs/development/python-modules/sqlalchemy/python-3.14-event-loop.patch
new file mode 100644
index 000000000000..272ae0b3fef6
--- /dev/null
+++ b/pkgs/development/python-modules/sqlalchemy/python-3.14-event-loop.patch
@@ -0,0 +1,15 @@
+diff --git a/lib/sqlalchemy/util/_concurrency_py3k.py b/lib/sqlalchemy/util/_concurrency_py3k.py
+index 0ba6d3d..f08b783 100644
+--- a/lib/sqlalchemy/util/_concurrency_py3k.py
++++ b/lib/sqlalchemy/util/_concurrency_py3k.py
+@@ -190,6 +190,10 @@ def get_event_loop():
+         try:
+             return asyncio.get_running_loop()
+         except RuntimeError:
++            if sys.version_info >= (3, 14):
++                loop = asyncio.new_event_loop()
++                asyncio.set_event_loop(loop)
++                return loop
+             return asyncio.get_event_loop_policy().get_event_loop()
+     else:
+         return asyncio.get_event_loop()
