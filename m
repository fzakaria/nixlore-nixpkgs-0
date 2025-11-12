From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pyroaring: relax cython
Date: Wed, 12 Nov 2025 23:04:37 +0000
Message-ID: <461070.patch.72243852b14c@nixpkgs.nixlore.dev>
In-Reply-To: <461070@nixpkgs.nixlore.dev>
References: <461070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461070/commits/72243852b14cd5da8a8e7d5fa733ea5c52723a37
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c92de0a516ea1ace0cad87a744e3ffe02986b6ca)
---
 pkgs/development/python-modules/pyroaring/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index d4978803306f..2088778cd0fd 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-g+xpQ2DuVn8b0DiIOY69QOH6iwOYHG4bltX1zbDemdI=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "cython>=3.0.2,<3.1.0" "cython"
+  '';
+
   build-system = [
     cython
     setuptools
