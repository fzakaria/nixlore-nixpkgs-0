From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pypy3Packages.virtualenv: add missing dependency
Date: Sun, 18 Jan 2026 17:53:19 +0000
Message-ID: <481375.patch.ca7340e211ba@nixpkgs.nixlore.dev>
In-Reply-To: <481375@nixpkgs.nixlore.dev>
References: <481375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481375/commits/ca7340e211bae5e6afd2aedf748f1756a3dd48e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index ca1667b4ca65..bcfbfb96cb7a 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -10,6 +10,7 @@
   hatch-vcs,
   hatchling,
   platformdirs,
+  pytest-freezer,
   pytest-mock,
   pytestCheckHook,
   time-machine,
@@ -43,6 +44,7 @@ buildPythonPackage rec {
     pytest-mock
     pytestCheckHook
   ]
+  ++ lib.optionals isPyPy [ pytest-freezer ]
   ++ lib.optionals (!isPyPy) [ time-machine ];
 
   disabledTestPaths = [
