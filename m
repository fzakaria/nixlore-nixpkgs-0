From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: 5.0 -> 5.1
Date: Sun, 04 Jan 2026 11:22:30 +0000
Message-ID: <476827.patch.dc1752739b76@nixpkgs.nixlore.dev>
In-Reply-To: <476827@nixpkgs.nixlore.dev>
References: <476827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476827/commits/dc1752739b76cf3462baf2e5f0a06ba51ed296cf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
(cherry picked from commit b062c5f1254cf043b4b71ea3d6936097c13378e7)
---
 pkgs/by-name/bu/buku/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/bu/buku/package.nix b/pkgs/by-name/bu/buku/package.nix
index 256a5ddb4fbd..da940b40dd73 100644
--- a/pkgs/by-name/bu/buku/package.nix
+++ b/pkgs/by-name/bu/buku/package.nix
@@ -23,7 +23,7 @@ let
 in
 with python3.pkgs;
 buildPythonApplication rec {
-  version = "5.0";
+  version = "5.1";
   pname = "buku";
   pyproject = true;
 
@@ -31,7 +31,7 @@ buildPythonApplication rec {
     owner = "jarun";
     repo = "buku";
     tag = "v${version}";
-    sha256 = "sha256-b3j3WLMXl4sXZpIObC+F7RRpo07cwJpAK7lQ7+yIzro=";
+    sha256 = "sha256-7ezAhKqykTpnfyK4+BLr/7+GBH720GxnEnkoJ/AIL08=";
   };
 
   nativeBuildInputs = [
@@ -60,16 +60,7 @@ buildPythonApplication rec {
   ]
   ++ lib.optionals withServer serverRequire;
 
-  preCheck = ''
-    # Disables a test which requires internet
-    substituteInPlace tests/test_bukuDb.py \
-      --replace "@pytest.mark.slowtest" "@unittest.skip('skipping')" \
-      --replace "self.assertEqual(shorturl, \"http://tny.im/yt\")" "" \
-      --replace "self.assertEqual(url, \"https://www.google.com\")" ""
-    substituteInPlace setup.py \
-      --replace mypy-extensions==0.4.1 mypy-extensions>=0.4.1
-  ''
-  + lib.optionalString (!withServer) ''
+  preCheck = lib.optionalString (!withServer) ''
     rm tests/test_{server,views}.py
   '';
 
