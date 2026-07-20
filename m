From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/87] python3.pkgs.pybind11: clean redundant "out = " argument builtins.derivation
Date: Mon, 20 Jul 2026 10:39:54 +0000
Message-ID: <543801.patch.eda32540dd73@nixpkgs.nixlore.dev>
In-Reply-To: <543801@nixpkgs.nixlore.dev>
References: <543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543801/commits/eda32540dd736a6566b96dcd4c0c698be137c7c7
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixcpp allows passing argument to builtins.derivation that conflict with
output names, but it silently ignores them. For example,

	derivation {
	  name = "test";
	  system = builtins.currentSystem;
	  builder = "/bin/sh";
	  args = ["-c" ": > $out"];
	  out = "banana";
	}

evaluates to the same derivation no matter the explicit value of "out".
Any coercible value produces the same result.
---
 pkgs/development/python-modules/pybind11/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 866dc6991c50..7e09806ce552 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -21,7 +21,6 @@ let
   setupHook = makeSetupHook {
     name = "pybind11-setup-hook";
     substitutions = {
-      out = placeholder "out";
       pythonInterpreter = python.pythonOnBuildForHost.interpreter;
       pythonIncludeDir = "${python}/include/${python.libPrefix}";
       pythonSitePackages = "${python}/${python.sitePackages}";
