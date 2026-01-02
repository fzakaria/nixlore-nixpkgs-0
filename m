From: =?utf-8?q?Ga=C3=A9tan_Lepage?= <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages: several fixes"
Date: Fri, 02 Jan 2026 22:18:01 +0000
Message-ID: <476390.patch.fad2ab8a4afb@nixpkgs.nixlore.dev>
In-Reply-To: <476390@nixpkgs.nixlore.dev>
References: <476390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476390/commits/fad2ab8a4afb76e3e04728e5241425dbcfc4668a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 9df48a47c598..1a0519f1e2ed 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -52,10 +52,15 @@ buildPythonPackage rec {
     hash = "sha256-fSQCvKaNMeCzguM2tcTJJlAeZQmzSJmbfEK35D8pQcs=";
   };
 
-  # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
-  # testing this on macOS under load.
   postPatch = lib.optionalString stdenv.buildPlatform.isDarwin ''
-    substituteInPlace tests/client/test_stdio.py \
+    # time.sleep(0.1) feels a bit optimistic and it has been flaky whilst
+    # testing this on macOS under load.
+    substituteInPlace \
+      "tests/client/test_stdio.py" \
+      "tests/server/fastmcp/test_integration.py" \
+      "tests/shared/test_ws.py" \
+      "tests/shared/test_sse.py" \
+      "tests/shared/test_streamable_http.py" \
       --replace-fail "time.sleep(0.1)" "time.sleep(1)"
   '';
 
