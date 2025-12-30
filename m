From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mcp: update postPatch
Date: Tue, 30 Dec 2025 19:43:50 +0000
Message-ID: <475389.patch.fa82e35cff84@nixpkgs.nixlore.dev>
In-Reply-To: <475389@nixpkgs.nixlore.dev>
References: <475389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475389/commits/fa82e35cff84e48b3fff7b58b4eae9b8f7f994fc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 1a0519f1e2ed..9df48a47c598 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -52,15 +52,10 @@ buildPythonPackage rec {
     hash = "sha256-fSQCvKaNMeCzguM2tcTJJlAeZQmzSJmbfEK35D8pQcs=";
   };
 
+  # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
+  # testing this on macOS under load.
   postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
-    # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
-    # testing this on macOS under load.
-    substituteInPlace \
-      "tests/client/test_stdio.py" \
-      "tests/server/fastmcp/test_integration.py" \
-      "tests/shared/test_ws.py" \
-      "tests/shared/test_sse.py" \
-      "tests/shared/test_streamable_http.py" \
+    substituteInPlace tests/client/test_stdio.py \
       --replace-fail "time.sleep(0.1)" "time.sleep(1)"
   '';
 
