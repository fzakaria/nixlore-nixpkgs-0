From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meraki: fix build
Date: Thu, 26 Mar 2026 09:52:21 +0000
Message-ID: <503692.patch.aa3331175360@nixpkgs.nixlore.dev>
In-Reply-To: <503692@nixpkgs.nixlore.dev>
References: <503692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503692/commits/aa3331175360dba3c808c9f0e04ea316bbf091c8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/meraki/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/meraki/default.nix b/pkgs/development/python-modules/meraki/default.nix
index 53c4e96a37aa..b2f2b45da6fa 100644
--- a/pkgs/development/python-modules/meraki/default.nix
+++ b/pkgs/development/python-modules/meraki/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage rec {
     hash = "sha256-B9eda7ccpCRGuBB2XfRI/Fz+MVBUIjFZzHYWfckQT2g=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools>=78.1.1,<79.0.0" "setuptools"
+  '';
+
   pythonRelaxDeps = [
     "pytest"
     "setuptools"
