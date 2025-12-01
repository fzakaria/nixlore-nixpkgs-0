From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gst-python: fix installCheckPhase
Date: Mon, 01 Dec 2025 20:18:18 +0000
Message-ID: <466937.patch.f24ba4158853@nixpkgs.nixlore.dev>
In-Reply-To: <466937@nixpkgs.nixlore.dev>
References: <466937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466937/commits/f24ba4158853e56ccbe843616b8a54e888600903
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests weren't calling `preCheck` as expected which is probably why the
tests failed in Darwin on Hydra.
---
 pkgs/development/python-modules/gst-python/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 1ac7962800a6..52c3119e435f 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -89,14 +89,14 @@ buildPythonPackage rec {
     (lib.mesonEnable "tests" gst-python.doInstallCheck)
   ];
 
-  # Tests are very flaky on Darwin.
-  # See: https://github.com/NixOS/nixpkgs/issues/454955
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
   # `buildPythonPackage` uses `installCheckPhase` and leaves `checkPhase`
   # empty. It renames `doCheck` from its arguments, but not `checkPhase`.
   # See: https://github.com/NixOS/nixpkgs/issues/47390
-  installCheckPhase = "mesonCheckPhase";
+  installCheckPhase = ''
+    runHook preCheck
+    mesonCheckPhase
+    runHook postCheck
+  '';
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     export DYLD_LIBRARY_PATH="${gst_all_1.gst-plugins-base}/lib"
