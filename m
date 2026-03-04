From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/53] python314Packages.praw: fix tests
Date: Wed, 04 Mar 2026 01:57:09 +0000
Message-ID: <496442.patch.6f2f470d98ff@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/6f2f470d98ff0fd38a36b9bb952d77ec0a88b19e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/praw/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index d425d832fab0..89a818e3c763 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -5,6 +5,7 @@
   betamax,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   flit-core,
   mock,
   prawcore,
@@ -26,6 +27,15 @@ buildPythonPackage rec {
     hash = "sha256-jxF7rlMwKIKwyYv35vYWAdtClsVhnIkywoyMQeggGBc=";
   };
 
+  patches = [
+    # fix tests under python 3.14
+    (fetchpatch {
+      url = "https://github.com/praw-dev/praw/commit/9edc0bfa62c1878c395d8bc225edfe87e4fc4cd4.patch";
+      includes = [ "tests/unit/test_reddit.py" ];
+      hash = "sha256-QozdHz8WPCsuBgFgx1j0NwFsPFBmq9KhKiW7B5/QmfE=";
+    })
+  ];
+
   build-system = [ flit-core ];
 
   dependencies = [
