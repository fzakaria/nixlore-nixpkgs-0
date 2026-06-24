From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pycurl: Allow websockets tests to run
Date: Wed, 24 Jun 2026 11:25:18 +0000
Message-ID: <534906.patch.339d13830e1e@nixpkgs.nixlore.dev>
In-Reply-To: <534906@nixpkgs.nixlore.dev>
References: <534906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534906/commits/339d13830e1ef7c50d1a856e1e706b71881f4f69
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

curlFull comes with websockets support which seems to fail the
websockets tests in pycurl, as it needs python websockets.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/pycurl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pycurl/default.nix b/pkgs/development/python-modules/pycurl/default.nix
index e37e001a3419..c9fd2a8d43f2 100644
--- a/pkgs/development/python-modules/pycurl/default.nix
+++ b/pkgs/development/python-modules/pycurl/default.nix
@@ -11,6 +11,7 @@
   flaky,
   flask,
   numpy,
+  websockets,
   setuptools,
 }:
 
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     flaky
     flask
     numpy
+    websockets
     pytestCheckHook
   ];
 
