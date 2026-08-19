From: =?utf-8?q?Ondrej_Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3packages.udsoncan: fix failing tests in Darwin sandbox
Date: Wed, 19 Aug 2026 00:02:12 +0000
Message-ID: <554120.patch.64ec292e38d2@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/64ec292e38d22c7855abc3fcffefaa201f850c96
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test/test_connection.py` tries to bind to localhost, which can be
disallowed in the Nix sandbox on Darwin. Add
`__darwinAllowLocalNetworking = true`, which ensures that local
networking is allowed when building the derivation.

(cherry picked from commit 4320f42de186fe3ffafe29ee73ca8741819317d2)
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
