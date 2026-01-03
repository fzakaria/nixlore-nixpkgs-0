From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp: fix build
Date: Sat, 03 Jan 2026 16:19:08 +0000
Message-ID: <476642.patch.a9b05592a20c@nixpkgs.nixlore.dev>
In-Reply-To: <476642@nixpkgs.nixlore.dev>
References: <476642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476642/commits/a9b05592a20cee3f6dd19a37a2952855727eca79
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postPatch script was failing because time.sleep(0.1) was removed from tests/server/fastmcp/test_integration.py in 1.25.0.
---
 pkgs/development/python-modules/mcp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mcp/default.nix b/pkgs/development/python-modules/mcp/default.nix
index 1a0519f1e2ed..71b2ffe2c24b 100644
--- a/pkgs/development/python-modules/mcp/default.nix
+++ b/pkgs/development/python-modules/mcp/default.nix
@@ -57,7 +57,6 @@ buildPythonPackage rec {
     # testing this on macOS under load.
     substituteInPlace \
       "tests/client/test_stdio.py" \
-      "tests/server/fastmcp/test_integration.py" \
       "tests/shared/test_ws.py" \
       "tests/shared/test_sse.py" \
       "tests/shared/test_streamable_http.py" \
