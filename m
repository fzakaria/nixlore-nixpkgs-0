From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.eth-utils: fix build
Date: Mon, 25 May 2026 21:18:27 +0000
Message-ID: <524203.patch.94e656c187fd@nixpkgs.nixlore.dev>
In-Reply-To: <524203@nixpkgs.nixlore.dev>
References: <524203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524203/commits/94e656c187fde7a2e2dd08af6b45607f16dc932e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- tests/core/functional-utils/test_type_inference.py

(cherry picked from commit 69a1cd81996a80342b5967283a92ed4b778de26f)
---
 pkgs/development/python-modules/eth-utils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index d708272873c1..21932a7e435a 100644
--- a/pkgs/development/python-modules/eth-utils/default.nix
+++ b/pkgs/development/python-modules/eth-utils/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     hash = "sha256-U1RSKaLw/gDg4lMjkTwR/Wfb5wqQctML9CDZBILMBys=";
   };
 
+  postPatch = ''
+    # type inference test output expectation changed slightly (don't ask me when it started...)
+    sed -i 's/builtins\.//g' tests/core/functional-utils/test_type_inference.py
+  '';
+
   build-system = [ setuptools ];
 
   propagatedBuildInputs = [
