From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pycapnp: fix failing tests
Date: Wed, 21 Jan 2026 15:22:42 +0000
Message-ID: <482314.patch.f7d4ba4c7ca7@nixpkgs.nixlore.dev>
In-Reply-To: <482314@nixpkgs.nixlore.dev>
References: <482314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482314/commits/f7d4ba4c7ca7739914e6e90fff7c1c5a6134aa5d
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycapnp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pycapnp/default.nix b/pkgs/development/python-modules/pycapnp/default.nix
index 2a60d3958e18..c1ea3054071e 100644
--- a/pkgs/development/python-modules/pycapnp/default.nix
+++ b/pkgs/development/python-modules/pycapnp/default.nix
@@ -10,6 +10,7 @@
   pkgconfig,
   pytest-asyncio,
   pytestCheckHook,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,12 @@ buildPythonPackage rec {
     # other than the builtin schemas (based on quick GitHub code search), so I don't
     # think it's worthwhile.
     (replaceVars ./include-paths.patch { inherit capnproto; })
+
+    # RuntimeError: There is no current event loop in thread 'MainThread'
+    (fetchpatch {
+      url = "https://github.com/capnproto/pycapnp/commit/aa90ab6844df4718f02e2ca4974858d5ab0b079c.patch";
+      hash = "sha256-pscOdgPotLZsW0XWyRTJigIDl3uWOizA1W0gQGZHSyg=";
+    })
   ];
 
   build-system = [
