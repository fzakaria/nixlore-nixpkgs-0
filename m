From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.http2irc: init at 0-unstable-2025-12-19
Date: Wed, 17 Dec 2025 20:35:58 +0000
Message-ID: <471799.patch.7ae7261a9686@nixpkgs.nixlore.dev>
In-Reply-To: <471799@nixpkgs.nixlore.dev>
References: <471799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471799/commits/7ae7261a9686e29e7f9c78aae44444b76b801603
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/http2irc/async_wrapper.py  |  4 ++
 .../python-modules/http2irc/default.nix       | 50 +++++++++++++++++++
 .../python-modules/http2irc/pyproject.toml    | 23 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 5 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/http2irc/async_wrapper.py
 create mode 100644 pkgs/development/python-modules/http2irc/default.nix
 create mode 100644 pkgs/development/python-modules/http2irc/pyproject.toml

diff --git a/pkgs/development/python-modules/http2irc/async_wrapper.py b/pkgs/development/python-modules/http2irc/async_wrapper.py
new file mode 100644
index 000000000000..e2b2cd7dd750
--- /dev/null
+++ b/pkgs/development/python-modules/http2irc/async_wrapper.py
@@ -0,0 +1,4 @@
+from http2irc import main
+import asyncio
+
+def async_main(): asyncio.run(main())
diff --git a/pkgs/development/python-modules/http2irc/default.nix b/pkgs/development/python-modules/http2irc/default.nix
new file mode 100644
index 000000000000..8dd67186b315
--- /dev/null
+++ b/pkgs/development/python-modules/http2irc/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitea,
+  buildPythonPackage,
+  setuptools,
+  aiohttp,
+  ircstates,
+  toml,
+}:
+
+buildPythonPackage rec {
+  pname = "http2irc";
+  version = "0-unstable-2025-12-19";
+
+  src = fetchFromGitea {
+    domain = "gitea.arpa.li";
+    owner = "ArchiveTeam";
+    repo = pname;
+    rev = "b300d8230a57d0430181bf902a684d7b901f3043";
+    hash = "sha256-MN2jyETPD+52WMRA8UUZulQgybWY0zh3Re97e16jKpI=";
+  };
+
+  prePatch = ''
+    cat ${./pyproject.toml} >pyproject.toml
+    mkdir http2irc
+    mv contrib http2irc/
+    cat ${./async_wrapper.py} >http2irc/async_wrapper.py
+    mv http2irc.py http2irc/__init__.py
+  '';
+  # do not run tests
+  #doCheck = false;
+
+  dependencies = [
+    aiohttp
+    ircstates
+    toml
+  ];
+
+  pyproject = true;
+  build-system = [
+    setuptools
+  ];
+
+  meta = {
+    description = "HTTP API to interact with IRC";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "http2irc";
+    maintainers = with lib.maintainers; [ klea ];
+  };
+}
diff --git a/pkgs/development/python-modules/http2irc/pyproject.toml b/pkgs/development/python-modules/http2irc/pyproject.toml
new file mode 100644
index 000000000000..7439f317d097
--- /dev/null
+++ b/pkgs/development/python-modules/http2irc/pyproject.toml
@@ -0,0 +1,23 @@
+[project]
+name = "http2irc"
+version = "0"
+dependencies = [
+    "aiohttp",
+    "ircstates",
+    "toml",
+]
+requires-python = ">=3.7"
+authors = [
+    {name = "JustAnotherArchivist"}
+]
+
+license = "AGPL-3.0-or-later"
+classifiers = [
+    "Programming Language :: Python",
+]
+
+[project.scripts]
+http2irc = 'http2irc.async_wrapper:async_main'
+
+[project.urls]
+Homepage = "https://gitea.arpa.li/ArchiveTeam/http2irc"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ddb40fe1109..b04456323c48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2852,6 +2852,8 @@ with pkgs;
 
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
+  http2irc = with python3Packages; toPythonApplication http2irc;
+
   httpie = with python3Packages; toPythonApplication httpie;
 
   hue-plus = libsForQt5.callPackage ../applications/misc/hue-plus { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0854d9f1692..53610e39b40a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7025,6 +7025,8 @@ self: super: with self; {
 
   http-sfv = callPackage ../development/python-modules/http-sfv { };
 
+  http2irc = callPackage ../development/python-modules/http2irc { };
+
   httpagentparser = callPackage ../development/python-modules/httpagentparser { };
 
   httpauth = callPackage ../development/python-modules/httpauth { };
