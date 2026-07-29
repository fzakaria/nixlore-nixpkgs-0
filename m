From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 03:15:33 +0000
Message-ID: <546940.patch.3c61e6a82f2d@nixpkgs.nixlore.dev>
In-Reply-To: <546940@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940/commits/3c61e6a82f2de7d5f037340127acf980de9de9d0
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: gemini cli
---
 pkgs/by-name/po/poetry/unwrapped.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index c56b56b66d23..3a24fc4c7099 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   findpython,
   installShellFiles,
   build,
@@ -45,6 +46,17 @@ buildPythonPackage rec {
     hash = "sha256-Mb1etVmBm542q7FrcMU6pzXdMUDQSpI8DFg/gbOiG4U=";
   };
 
+  patches = [
+    # since virtualenv update to 21.6.1 the poetry tests do not pass.
+    # This should be removed once the upstream PR is merged and released.
+    # See : https://github.com/python-poetry/poetry/pull/10994
+    (fetchpatch {
+      url = "https://github.com/python-poetry/poetry/commit/aedda8577cd6e7c2d2b983130933a640b1b6545a.patch";
+      hash = "sha256-n1etA9em5+kvCN4yiLwBensUb7n6asW+xrIEhA9fNaE=";
+      excludes = [ "poetry.lock" ];
+    })
+  ];
+
   build-system = [
     poetry-core
   ];
