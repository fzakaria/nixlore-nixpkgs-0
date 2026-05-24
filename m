From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.item-synchronizer: relax bidict and bubop bounds
Date: Sun, 24 May 2026 02:54:19 +0000
Message-ID: <523520.patch.2aabfbbca90c@nixpkgs.nixlore.dev>
In-Reply-To: <523520@nixpkgs.nixlore.dev>
References: <523520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523520/commits/2aabfbbca90c104c58feba91268f40a552d8c135
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/item-synchronizer/default.nix         | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/item-synchronizer/default.nix b/pkgs/development/python-modules/item-synchronizer/default.nix
index 5b4e55349971..85f0332c71da 100644
--- a/pkgs/development/python-modules/item-synchronizer/default.nix
+++ b/pkgs/development/python-modules/item-synchronizer/default.nix
@@ -19,12 +19,13 @@ buildPythonPackage rec {
     hash = "sha256-+mviKtCLlJhYV576Q07kcFJvtls5qohKSrqZtBqE/s4=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail 'bidict = "^0.21.4"' 'bidict = "^0.23"'
-  '';
-
   nativeBuildInputs = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "bidict"
+    "bubop"
+  ];
+
   propagatedBuildInputs = [
     bidict
     bubop
