From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mygpoclient: fix tests on Python 3.14
Date: Sun, 27 Sep 2026 02:55:40 +0000
Message-ID: <567320.patch.7b7d463dfde8@nixpkgs.nixlore.dev>
In-Reply-To: <567320@nixpkgs.nixlore.dev>
References: <567320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567320/commits/7b7d463dfde870c68626d7af61e54267129b2d68
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mygpoclient/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index 5c18cb00ba2b..7ac609529b02 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -20,6 +20,13 @@ buildPythonPackage rec {
     hash = "sha256-g4iPw6i8Gy3kvIjHCyGLJNHNb+osaCmc46hIryrodi8=";
   };
 
+  # Use fork instead of forkserver to avoid server not being started yet
+  # before test
+  postPatch = ''
+    substituteInPlace mygpoclient/http_test.py \
+      --replace-fail "multiprocessing.Process(" 'multiprocessing.get_context("fork").Process('
+  '';
+
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "mygpoclient" ];
