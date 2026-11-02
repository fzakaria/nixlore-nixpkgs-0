From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/55] python3Packages.pytest-scim2-server: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:24 +0000
Message-ID: <582104.patch.57e484b516c8@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/57e484b516c840f92e8570eba4b5e2d7acb0d51a
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytest-scim2-server/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-scim2-server/default.nix b/pkgs/development/python-modules/pytest-scim2-server/default.nix
index 08a45f80ab2f..901872bb1b88 100644
--- a/pkgs/development/python-modules/pytest-scim2-server/default.nix
+++ b/pkgs/development/python-modules/pytest-scim2-server/default.nix
@@ -32,14 +32,14 @@ buildPythonPackage rec {
     scim2-server
   ];
 
+  nativeBuildInputs = [ cacert ];
+
   nativeCheckInputs = [
     pytestCheckHook
     scim2-client
   ]
   ++ scim2-client.optional-dependencies.httpx;
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   pythonImportsCheck = [ "pytest_scim2_server" ];
 
   meta = {
