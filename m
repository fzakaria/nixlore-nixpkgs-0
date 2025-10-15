From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pykalman: relax scikit-base constraint to allow 0.13.0
Date: Wed, 15 Oct 2025 01:33:39 +0000
Message-ID: <452128.patch.b8a82c51eb95@nixpkgs.nixlore.dev>
In-Reply-To: <452128@nixpkgs.nixlore.dev>
References: <452128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452128/commits/b8a82c51eb9572efcc1c2567e71b712ac384f3aa
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykalman/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pykalman/default.nix b/pkgs/development/python-modules/pykalman/default.nix
index 4d8b902b46b7..1be45692ea17 100644
--- a/pkgs/development/python-modules/pykalman/default.nix
+++ b/pkgs/development/python-modules/pykalman/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     scikit-base
   ];
 
+  pythonRelaxDeps = [ "scikit-base" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "pykalman" ];
 
