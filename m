From: "hellwolf" <hellwolf@freehell.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.eth-utils: fix build
Date: Mon, 25 May 2026 09:00:09 +0000
Message-ID: <523924.patch.69a1cd81996a@nixpkgs.nixlore.dev>
In-Reply-To: <523924@nixpkgs.nixlore.dev>
References: <523924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523924/commits/69a1cd81996a80342b5967283a92ed4b778de26f
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- tests/core/functional-utils/test_type_inference.py
---
 pkgs/development/python-modules/eth-utils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
index de900bd0fe23..229dd81b8b1d 100644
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
