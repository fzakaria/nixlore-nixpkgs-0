From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.buildPythonPackage: do not wrap programs on WASI
Date: Mon, 26 Oct 2026 08:09:47 +0000
Message-ID: <579118.patch.007e7ddf698a@nixpkgs.nixlore.dev>
In-Reply-To: <579118@nixpkgs.nixlore.dev>
References: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118/commits/007e7ddf698ad8e18c738728a2a1cd9bc40f4d3a
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WASI has no shell, thus a wrapper script cannot run there. Also, `wrapPython` needs `runtimeShell` for the host platform, and bash does not evaluate for WASI.

Now `dontWrapPythonPrograms` is true by default on WASI, and `wrapPython` is not a build input there. Native derivations do not change.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 .../interpreters/python/mk-python-derivation.nix         | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index c38259c642f1..fe56907432d3 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -172,8 +172,9 @@ lib.extendMkDerivation {
       # generated binaries.
       makeWrapperArgs ? [ ],
 
-      # Skip wrapping of python programs altogether
-      dontWrapPythonPrograms ? false,
+      # Skip wrapping of python programs altogether.
+      # The default is true on WASI: WASI has no shell, thus a wrapper script cannot run.
+      dontWrapPythonPrograms ? python.stdenv.hostPlatform.isWasi,
 
       # Don't use Pip to install a wheel
       # Note this is actually a variable for the pipInstallPhase in pip's setupHook.
@@ -302,7 +303,11 @@ lib.extendMkDerivation {
 
       nativeBuildInputs = [
         python
+      ]
+      ++ optionals (!python.stdenv.hostPlatform.isWasi) [
         wrapPython
+      ]
+      ++ [
         ensureNewerSourcesForZipFilesHook # move to wheel installer (pip) or builder (setuptools, flit, ...)?
         pythonRemoveTestsDirHook
       ]
