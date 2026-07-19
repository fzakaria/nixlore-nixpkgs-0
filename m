From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.clarabel: enable tests
Date: Sun, 19 Jul 2026 01:21:57 +0000
Message-ID: <543381.patch.3fe0244f3b11@nixpkgs.nixlore.dev>
In-Reply-To: <543381@nixpkgs.nixlore.dev>
References: <543381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543381/commits/3fe0244f3b11bbf6d316e4a24ba1b48ffa1d7cea
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clarabel/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clarabel/default.nix b/pkgs/development/python-modules/clarabel/default.nix
index 66891ba7decc..b3aa284f6264 100644
--- a/pkgs/development/python-modules/clarabel/default.nix
+++ b/pkgs/development/python-modules/clarabel/default.nix
@@ -8,6 +8,7 @@
   cffi,
   numpy,
   scipy,
+  pytestCheckHook,
   nix-update-script,
 }:
 
@@ -41,12 +42,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "clarabel" ];
 
-  # no tests but run the same examples as .github/workflows/pypi.yaml
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  postCheck = ''
     python examples/python/example_sdp.py
     python examples/python/example_qp.py
-    runHook postCheck
   '';
 
   passthru.updateScript = nix-update-script { };
