From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.debugpy: disable test
Date: Sat, 19 Sep 2026 08:49:30 +0000
Message-ID: <564842.patch.902384f2cd89@nixpkgs.nixlore.dev>
In-Reply-To: <564842@nixpkgs.nixlore.dev>
References: <564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564842/commits/902384f2cd890c1877fae466979cd4e327e1ca01
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works locally but not on hydra
---
 pkgs/development/python-modules/debugpy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
index 3e91f4bdf291..8ef62147eb88 100644
--- a/pkgs/development/python-modules/debugpy/default.nix
+++ b/pkgs/development/python-modules/debugpy/default.nix
@@ -132,6 +132,8 @@ buildPythonPackage rec {
   disabledTests = [
     # hanging test (flaky)
     "test_systemexit"
+    # Test doesn't pass on hydra
+    "test_conditional_breakpoint"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
