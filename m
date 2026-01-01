From: =?utf-8?q?Emilio_L=C3=B3pez?= <emilio.lopez@trailofbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mcp: fix tests on darwin
Date: Thu, 01 Jan 2026 16:56:39 +0000
Message-ID: <475952.patch.5f81fd6c688e@nixpkgs.nixlore.dev>
In-Reply-To: <475952@nixpkgs.nixlore.dev>
References: <475952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475952/commits/5f81fd6c688e9ae278303aaddb7b900ec5d67532
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 1a0519f1e2ed..5555b885fd14 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -57,11 +57,11 @@ buildPythonPackage rec {
     # testing this on macOS under load.
     substituteInPlace \
       "tests/client/test_stdio.py" \
-      "tests/server/fastmcp/test_integration.py" \
+      --replace-fail "time.sleep(0.1)" "time.sleep(1)"
+    substituteInPlace \
       "tests/shared/test_ws.py" \
       "tests/shared/test_sse.py" \
-      "tests/shared/test_streamable_http.py" \
-      --replace-fail "time.sleep(0.1)" "time.sleep(1)"
+      --replace-fail "time.sleep(0.5)" "time.sleep(1)"
   '';
 
   build-system = [
