From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/55] python3Packages.shiny: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:23 +0000
Message-ID: <582104.patch.b1917d855005@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/b1917d855005cd883ade09e9b9127c569db5b010
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 7fbb4164db45..6b964ef79f91 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -97,6 +97,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "shiny" ];
 
+  nativeBuildInputs = [ cacert ];
+
   nativeCheckInputs = [
     anthropic
     google-generativeai
@@ -123,8 +125,6 @@ buildPythonPackage (finalAttrs: {
     "-o asyncio_default_fixture_loop_scope=function"
   ];
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   disabledTests = [
     # Requires unpackaged brand-yml
     "test_theme_from_brand_base_case_compiles"
