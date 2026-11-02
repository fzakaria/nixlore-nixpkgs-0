From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/55] python3Packages.cert-chain-resolver: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:18 +0000
Message-ID: <582104.patch.5dfbe7393b62@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/5dfbe7393b626a3aa70afc4a653a3ec6dc10aaad
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cert-chain-resolver/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cert-chain-resolver/default.nix b/pkgs/development/python-modules/cert-chain-resolver/default.nix
index a5aa6edc6f0e..59e5fafea407 100644
--- a/pkgs/development/python-modules/cert-chain-resolver/default.nix
+++ b/pkgs/development/python-modules/cert-chain-resolver/default.nix
@@ -26,14 +26,14 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ cryptography ];
 
+  nativeBuildInputs = [ cacert ];
+
   nativeCheckInputs = [
     pytestCheckHook
     pytest-mock
     six
   ];
 
-  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-
   disabledTests = [
     # Tests require network access
     "test_cert_returns_completed_chain"
