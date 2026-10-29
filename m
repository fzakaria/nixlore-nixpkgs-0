From: "Andrea Serra" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: patch stateful proxy teardown for anyio >= 4.14
Date: Thu, 29 Oct 2026 07:12:29 +0000
Message-ID: <580411.patch.b6aa929c5059@nixpkgs.nixlore.dev>
In-Reply-To: <580411@nixpkgs.nixlore.dev>
References: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411/commits/b6aa929c505955e20c5721aa8ab12f81b49a81c3
X-GitHub-Login: andreaserradev-gbj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyio >= 4.14 changed CancelledError propagation on cancel-scope exit,
tripping fastmcp 3.2.3's client teardown in the check phase. Apply the
upstream fix (PrefectHQ/fastmcp#4363) rather than disabling the tests.

Resolves #580398

Not-cherry-picked-because: fastmcp 3.2.3 does not exist on master; this is a stable-only regression fix
Assisted-by: ollama (deepseek-v4.1-flash:1017-cloud)
---
 .../python-modules/fastmcp/default.nix          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 5a82e61c88cf..f480f1f88d97 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   writableTmpDirAsHomeHook,
 
   # build-system
@@ -65,6 +66,22 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-YfFAJvfKLOgfGFWyQmR4FGHrRc066Y0mAYhXJqJ9vyw=";
   };
 
+  patches = [
+    # Shield the stateful proxy disconnect during session teardown; without it
+    # anyio >= 4.14 aborts the teardown and the proxy tests fail.
+    (fetchpatch {
+      url = "https://github.com/PrefectHQ/fastmcp/commit/ddcdf648131b51d605f133d13e5c942ea008ab28.patch";
+      stripLen = 2;
+      extraPrefix = "src/";
+      hash = "sha256-A4dPqgneJRZ/TBbiZOzJTpmMFMQbS6HOaxgmtXkPJe0=";
+    })
+  ];
+
+  postPatch = ''
+    # The patch's `anyio.CancelScope` needs a name 3.2.3 does not import.
+    sed -i '/^import base64$/i import anyio' src/fastmcp/server/providers/proxy.py
+  '';
+
   build-system = [
     hatchling
     uv-dynamic-versioning
