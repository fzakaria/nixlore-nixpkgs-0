From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] knot-resolver_6: 6.4.2 -> 6.5.0
Date: Wed, 07 Oct 2026 06:52:07 +0000
Message-ID: <571196.patch.8605b1d06f7b@nixpkgs.nixlore.dev>
In-Reply-To: <571196@nixpkgs.nixlore.dev>
References: <571196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571196/commits/8605b1d06f7bd6d4a81ec2a37aa7fa6676db29ca
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There've been relatively big changes overall:
https://gitlab.nic.cz/knot/knot-resolver/-/releases/v6.5.0

(cherry picked from commit f5a7fb0cfb27694010888bcf1c824371a1f6c0c5)
---
 .../kn/knot-resolver-manager_6/package.nix        | 12 +++---------
 .../rewrap-supervisor.patch                       | 15 +++++----------
 pkgs/by-name/kn/knot-resolver_6/package.nix       |  4 ++--
 3 files changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index cb449cb1df97..253ba8814bc6 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -22,17 +22,12 @@ python3Packages.buildPythonPackage {
 
   # Propagate meson config from the C part to the python part.
   postPatch = ''
-    cp '${kresd.config_py}'/knot_resolver/constants.py ./python/knot_resolver/
-  ''
-  # On non-Linux let's simplify construction of the knot-resolver command line,
-  # as it would break because of nixpkgs-specific wrapping of python packages.
-  + ''
-    substituteInPlace python/knot_resolver/controller/supervisord/config_file.py \
-      --replace-fail 'args = [sys.executable] + sys.argv' 'args = sys.argv'
+    sed "s|^PYBIN_DIR = .*|PYBIN_DIR = Path('$out/bin')|" \
+      < '${kresd.config_py}'/knot_resolver/constants.py \
+      > ./python/knot_resolver/constants.py
   '';
 
   build-system = with python3Packages; [
-    poetry-core
     setuptools
   ];
 
@@ -43,7 +38,6 @@ python3Packages.buildPythonPackage {
     pyyaml
     prometheus-client # optional, for prometheus metrics
     supervisor
-    typing-extensions
     watchdog # optional, watching changes in files (TLS certs, RPZs)
   ];
 
diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/rewrap-supervisor.patch b/pkgs/by-name/kn/knot-resolver-manager_6/rewrap-supervisor.patch
index 5569059cefec..1b11a1962c6a 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/rewrap-supervisor.patch
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/rewrap-supervisor.patch
@@ -1,14 +1,9 @@
-diff --git a/pyproject.toml b/pyproject.toml
-index 22d6ca5b0d..15acfb3c6c 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -71,6 +71,9 @@
- [tool.poetry.scripts]
- kresctl = 'knot_resolver.client.main:main'
- knot-resolver = 'knot_resolver.manager.main:main'
+@@ -60,4 +60,6 @@
+ knot-resolver = "knot_resolver.main:main"
+ kres-manager = "knot_resolver.manager.main:main"
+ kresctl = "knot_resolver.client.main:main"
 +supervisord = 'supervisor.supervisord:main'
 +supervisorctl = 'supervisor.supervisorctl:main'
-+
-
- [tool.poe.tasks]
- # tasks runed through scripts located in 'scripts/poe-tasks/'
+ 
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 4cd3344af18e..9056c7930e29 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -36,11 +36,11 @@ let
   # TODO: we could cut the `let` short here, but it would de-indent everything.
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "knot-resolver_6";
-    version = "6.4.2";
+    version = "6.5.0";
 
     src = fetchurl {
       url = "https://knot-resolver.nic.cz/release/knot-resolver-${finalAttrs.version}.tar.xz";
-      hash = "sha256-hUrSM2e6tmOS99dPFC8iGeMJCugRJrY1Qw/OexkW8aM=";
+      hash = "sha256-hFmbv4iezHiSrqvAiHUzVdYzJjVOWZK1Ol7IIwYiTuY=";
     };
 
     outputs = [
