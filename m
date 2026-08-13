From: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3packages.udsoncan: fix failing tests in Darwin sandbox
Date: Thu, 13 Aug 2026 11:33:20 +0000
Message-ID: <552254.patch.4320f42de186@nixpkgs.nixlore.dev>
In-Reply-To: <552254@nixpkgs.nixlore.dev>
References: <552254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552254/commits/4320f42de186fe3ffafe29ee73ca8741819317d2
X-GitHub-Login: WOnder93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test/test_connection.py` tries to bind to localhost, which can be
disallowed in the Nix sandbox on Darwin. Add
`__darwinAllowLocalNetworking = true`, which ensures that local
networking is allowed when building the derivation.
---
 pkgs/development/python-modules/udsoncan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/udsoncan/default.nix b/pkgs/development/python-modules/udsoncan/default.nix
index 0dd4699d080e..575c51ead647 100644
--- a/pkgs/development/python-modules/udsoncan/default.nix
+++ b/pkgs/development/python-modules/udsoncan/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage (finalAttrs: {
     setuptools
   ];
 
+  # test/test_connection.py binds a socket on 127.0.0.1
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
