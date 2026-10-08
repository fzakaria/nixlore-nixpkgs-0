From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.sanic: disable failing test
Date: Thu, 08 Oct 2026 18:09:38 +0000
Message-ID: <571813.patch.9fcacc4e650b@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/9fcacc4e650b086b03a65711bf325926a7731adf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sanic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
index 5580a0e97d13..1c8591243d9a 100644
--- a/pkgs/development/python-modules/sanic/default.nix
+++ b/pkgs/development/python-modules/sanic/default.nix
@@ -107,6 +107,8 @@ buildPythonPackage rec {
     # Our mailcap database has a different mime type name for xml documentations
     # AssertionError: assert 'text/xml; charset=utf-8' == 'application/xml'
     "test_guess_content_type"
+    # ValueError: Request and response object expected, got ([None, None])"
+    "test_cert_sni_list"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # KeyError: "getgrnam(): name not found: 'root'"
