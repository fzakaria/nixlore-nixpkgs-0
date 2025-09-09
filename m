From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] audit: enable python on cross
Date: Tue, 09 Sep 2025 16:45:30 +0000
Message-ID: <441506.patch.211b818f9f88@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506/commits/211b818f9f88ee31fe5b5e5552e15b6282a27864
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously, audit would attempt to execute the hostPlatform python to gather extra info, which broke on cross.
This was fixed upstream in https://github.com/linux-audit/audit-userspace/commit/8f6095a9fbbd52816a5b40f08c744d4d84cd7984,
so the audit python module just works, even on cross.

Python support is still disabled on static, because the module wouldn't be importable anyways.
---
 pkgs/by-name/au/audit/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
index de2e23f47a5b..4e7fd04acb84 100644
--- a/pkgs/by-name/au/audit/package.nix
+++ b/pkgs/by-name/au/audit/package.nix
@@ -7,15 +7,12 @@
   bashNonInteractive,
   buildPackages,
   linuxHeaders,
-  python3,
+  python3Packages,
   swig,
   libcap_ng,
   installShellFiles,
 
-  # Enabling python support while cross compiling would be possible, but the
-  # configure script tries executing python to gather info instead of relying on
-  # python3-config exclusively
-  enablePython ? stdenv.hostPlatform == stdenv.buildPlatform,
+  enablePython ? !stdenv.hostPlatform.isStatic,
 
   # passthru
   nix-update-script,
@@ -63,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
   ]
   ++ lib.optionals enablePython [
-    python3
+    python3Packages.python # for python3-config
     swig
   ];
 
@@ -89,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     # capability dropping, currently mostly for plugins as those get spawned as root
     # see auditd-plugins(5)
     "--with-libcap-ng=yes"
-    (if enablePython then "--with-python" else "--without-python")
+    (lib.withFeature enablePython "python3")
   ];
 
   __structuredAttrs = true;
@@ -100,6 +97,12 @@ stdenv.mkDerivation (finalAttrs: {
     bashNonInteractive
   ];
 
+  nativeCheckInputs = lib.optionals enablePython [
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  pythonImportsCheck = [ "audit" ];
+
   doCheck = true;
 
   postInstall = ''
