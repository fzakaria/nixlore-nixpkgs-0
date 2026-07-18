From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.falcon: refactor
Date: Sat, 18 Jul 2026 10:31:24 +0000
Message-ID: <543185.patch.2124090ada11@nixpkgs.nixlore.dev>
In-Reply-To: <543185@nixpkgs.nixlore.dev>
References: <543185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543185/commits/2124090ada11ba0c14a82ec53706072f163d8758
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/falcon/default.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
index 0470435d9256..3a601f1bebbe 100644
--- a/pkgs/development/python-modules/falcon/default.nix
+++ b/pkgs/development/python-modules/falcon/default.nix
@@ -14,6 +14,7 @@
   cbor2,
   httpx,
   msgpack,
+  msgspec,
   mujson,
   orjson,
   pytest7CheckHook,
@@ -39,16 +40,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ] ++ lib.optionals (!isPyPy) [ cython ];
 
+  # Required by WSGI server tests that bind to localhost.
   __darwinAllowLocalNetworking = true;
 
   preCheck = ''
-    export HOME=$TMPDIR
-    cp -R tests examples $TMPDIR
-    pushd $TMPDIR
-  '';
-
-  postCheck = ''
-    popd
+    # Prevent python -m pytest from importing Falcon from the source tree.
+    export PYTHONSAFEPATH=1
   '';
 
   nativeCheckInputs = [
@@ -70,7 +67,9 @@ buildPythonPackage rec {
     msgpack
     mujson
     ujson
-  ];
+  ]
+  # msgspec does not support PyPy or Python 3.15+.
+  ++ lib.optionals (!isPyPy && !pythonAtLeast "3.15") [ msgspec ];
 
   enabledTestPaths = [ "tests" ];
 
@@ -88,5 +87,6 @@ buildPythonPackage rec {
     description = "Ultra-reliable, fast ASGI+WSGI framework for building data plane APIs at scale";
     homepage = "https://falconframework.org/";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hoh ];
   };
 }
