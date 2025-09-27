From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.amazon-ion: use pytest_7
Date: Sat, 27 Sep 2025 08:11:11 +0000
Message-ID: <446573.patch.36040bb2438a@nixpkgs.nixlore.dev>
In-Reply-To: <446573@nixpkgs.nixlore.dev>
References: <446573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446573/commits/36040bb2438a4a27d94b31524381faa60a18ad8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amazon-ion/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index a7569cd5d06a..f4819606c9c7 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   jsonconversion,
   pytestCheckHook,
+  pytest_7,
   pythonOlder,
   setuptools,
   six,
@@ -43,7 +44,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     cbor2
     docopt
-    pytestCheckHook
+    (pytestCheckHook.override { pytest = pytest_7; })
     tabulate
   ];
 
