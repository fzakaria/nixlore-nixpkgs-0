From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] knot-resolver*_6: fixup darwin
Date: Sat, 06 Dec 2025 00:14:02 +0000
Message-ID: <468271.patch.f88ce17c508e@nixpkgs.nixlore.dev>
In-Reply-To: <468271@nixpkgs.nixlore.dev>
References: <468271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468271/commits/f88ce17c508e1808f7079a483f5a6d5110ed57df
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now it starts and resolves on an aarch64-darwin.

(cherry picked from commit 330fc1e703235a28f2a12103f1f8270648147887)
---
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix |  7 +++++++
 pkgs/by-name/kn/knot-resolver_6/package.nix         | 10 ++++++++++
 2 files changed, 17 insertions(+)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 0f10f208e7be..c7c6f7d7f493 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -25,6 +25,12 @@ python3Packages.buildPythonPackage {
     substitute '${knot-resolver.unwrapped.config_py}'/knot_resolver/constants.py ./python/knot_resolver/constants.py \
       --replace-fail '${knot-resolver.unwrapped.out}/etc' '/etc' \
       --replace-fail '${knot-resolver.unwrapped.out}/sbin' '${knot-resolver}/bin'
+  ''
+  # On non-Linux let's simplify construction of the knot-resolver command line,
+  # as it would break because of nixpkgs-specific wrapping of python packages.
+  + ''
+    substituteInPlace python/knot_resolver/controller/supervisord/config_file.py \
+      --replace-fail 'args = [sys.executable] + sys.argv' 'args = sys.argv'
   '';
 
   build-system = with python3Packages; [
@@ -42,6 +48,7 @@ python3Packages.buildPythonPackage {
     typing-extensions
   ];
 
+  doCheck = python3Packages.stdenv.isLinux; # maybe in future
   nativeCheckInputs = with python3Packages; [
     augeas
     dnspython
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 87b735049c04..ae9f5e88c9aa 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   # native deps.
   runCommand,
   pkg-config,
@@ -48,6 +49,15 @@ let
       "config_py"
     ];
 
+    patches = [
+      (fetchpatch {
+        name = "test-cache-aarch64-darwin.patch";
+        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/d155d0dbe408a3327b39f70e122aea6fb2b86684.diff";
+        excludes = [ "NEWS" ];
+        hash = "sha256-3w33v8UfhGdA50BlkfHpQLFxg+5ELk0lp7RzgvkSzK8=";
+      })
+    ];
+
     # Path fixups for the NixOS service.
     # systemd Exec* options are difficult to override in NixOS *if present*, so we drop them.
     postPatch = ''
