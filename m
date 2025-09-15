From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python3Packages.tensorflow: drop dependency on keras and libclang
Date: Mon, 15 Sep 2025 03:53:33 +0000
Message-ID: <443053.patch.1e38b26252e3@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/1e38b26252e3938781f46346241cb7865a6a1c58
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now check runtime requirements for binary wheels and these two
libraries apparently were missing all along.

That did not cause any issues and I think we can skip them until someone
complains about it.
---
 pkgs/development/python-modules/tensorflow/bin.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index f15160a2c31c..d06a317edd94 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -99,6 +99,11 @@ buildPythonPackage rec {
   ]
   ++ lib.optional (!isPy3k) mock;
 
+  pythonRemoveDeps = [
+    "libclang"
+    "keras"
+  ];
+
   preConfigure = ''
     unset SOURCE_DATE_EPOCH
 
