From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/55] python3Packages.jsonschema-rs: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:30 +0000
Message-ID: <582104.patch.3e765789315e@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/3e765789315ed439c26aae7313a358e187af0795
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonschema-rs/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index e735ec66a3bd..d3d5fd73e97a 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -33,16 +33,11 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    cacert
     hypothesis
     pytestCheckHook
   ];
 
-  preCheck = ''
-    # reqwest fails to build its HTTP client on Linux without a CA bundle
-    # ("No CA certificates were loaded from the system").
-    export SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt"
-  '';
-
   # Need the official JSON Schema Test Suite, which is fetched as a git
   # submodule and not bundled in the sdist.
   disabledTestPaths = [
