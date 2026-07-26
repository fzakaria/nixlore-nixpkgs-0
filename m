From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvdlib: fix version
Date: Sun, 26 Jul 2026 10:05:32 +0000
Message-ID: <545899.patch.41c457b8fd11@nixpkgs.nixlore.dev>
In-Reply-To: <545899@nixpkgs.nixlore.dev>
References: <545899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545899/commits/41c457b8fd114d0f97952dd87bbaa3f8b728fcd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nvdlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/nvdlib/default.nix b/pkgs/development/python-modules/nvdlib/default.nix
index 9ce26fe50c68..ca00c6ae8e3d 100644
--- a/pkgs/development/python-modules/nvdlib/default.nix
+++ b/pkgs/development/python-modules/nvdlib/default.nix
@@ -20,6 +20,11 @@ buildPythonPackage rec {
     hash = "sha256-FjeYJMMccao9KJMcJBKtt5QhpQEEbcPyNunj+VqMdx0=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='0.8.2'," "version = '${version}',"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [ requests ];
