From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.osadl-matrix: fix version in VERSION
Date: Wed, 17 Jun 2026 20:52:33 +0000
Message-ID: <532778.patch.e6bf6e9fdcf5@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/e6bf6e9fdcf5b9c7a833d05b3f8857142924fe50
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/osadl-matrix/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/osadl-matrix/default.nix b/pkgs/development/python-modules/osadl-matrix/default.nix
index 405fcc7e1e7d..f781f29389d7 100644
--- a/pkgs/development/python-modules/osadl-matrix/default.nix
+++ b/pkgs/development/python-modules/osadl-matrix/default.nix
@@ -24,6 +24,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-vcSaWDX8P07Bj035vGq5dZYO+WkZOod7tTubWygl27k=";
   };
 
+  postPatch = ''
+    echo '${finalAttrs.version}' > VERSION
+  '';
+
   build-system = [
     setuptools
   ];
