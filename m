From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jupyterLib: init
Date: Sun, 07 Sep 2025 13:44:00 +0000
Message-ID: <440940.patch.568c60977d14@nixpkgs.nixlore.dev>
In-Reply-To: <440940@nixpkgs.nixlore.dev>
References: <440940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440940/commits/568c60977d14bfc16b74c77aa804196efb48b989
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial effort to provide a better interface to jupyter in nixpkgs.
There has been effort with jupyterWith then jupyenv but having some more
foundations in nixpkgs could cover 80% usecases.

See https://github.com/NixOS/nixpkgs/pull/278315 for a first effort.

The starting point for me was when nixpkgs failed evaluating because I
had not provided logo32 and logo64.
The evaluation failure was somewhere in a nix code which is kinda scary.
Providing an interface/abstraction could help with documentation and
renaming of arguments to be closer to jupyter (I am thinking
interruptMode vs interrupt_mode ?).
---
 pkgs/applications/editors/jupyter/kernel.nix |  4 ++--
 pkgs/applications/editors/jupyter/lib.nix    | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/editors/jupyter/lib.nix

diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index 4496b943997b..9d4ff0a5f572 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -2,16 +2,16 @@
   lib,
   stdenv,
   python3,
+  jupyterLib,
 }:
 
 let
-
   default = {
     python3 =
       let
         env = (python3.withPackages (ps: with ps; [ ipykernel ]));
       in
-      {
+      jupyterLib.mkKernelDefinition {
         displayName = "Python 3";
         argv = [
           env.interpreter
diff --git a/pkgs/applications/editors/jupyter/lib.nix b/pkgs/applications/editors/jupyter/lib.nix
new file mode 100644
index 000000000000..e521c6a72d1e
--- /dev/null
+++ b/pkgs/applications/editors/jupyter/lib.nix
@@ -0,0 +1,19 @@
+{
+
+  # creates definitions that can be passed on to jupyter-kernel.create like this:
+  # jupyter-kernel.create { definitions = { python3 = jupyterLib.mkKernelDefinition { ... } } }
+  mkKernelDefinition = {
+      # interpreter and its arguments
+      argv ? [],
+      displayName ? language,
+      # e.g. "python"
+      language,
+      interruptMode ? null,
+      metadata ? "",
+      logo32 ? null,
+      logo64 ? null,
+      extraPaths ? {},
+      ...
+    }@unfilteredKernel:
+      unfilteredKernel;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1a6a6b1cf8d..4bda3a0de22f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3279,6 +3279,8 @@ with pkgs;
 
   jupyter-kernel = callPackage ../applications/editors/jupyter/kernel.nix { };
 
+  jupyterLib = callPackage ../applications/editors/jupyter/kernel.nix { };
+
   wrapKakoune =
     kakoune: attrs:
     callPackage ../applications/editors/kakoune/wrapper.nix (attrs // { inherit kakoune; });
