From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.manifestoo-core: add tests
Date: Mon, 22 Sep 2025 13:47:54 +0000
Message-ID: <445225.patch.f09bbbc21788@nixpkgs.nixlore.dev>
In-Reply-To: <445225@nixpkgs.nixlore.dev>
References: <445225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445225/commits/f09bbbc21788c7f8968461077c2d3615591a3250
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/manifestoo-core/default.nix         | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/manifestoo-core/default.nix b/pkgs/development/python-modules/manifestoo-core/default.nix
index bd13239399d3..1bb2106a90d1 100644
--- a/pkgs/development/python-modules/manifestoo-core/default.nix
+++ b/pkgs/development/python-modules/manifestoo-core/default.nix
@@ -1,10 +1,14 @@
 {
   buildPythonPackage,
+  coverage,
+  git,
   typing-extensions,
   fetchPypi,
   lib,
   nix-update-script,
   hatch-vcs,
+  pkg-metadata,
+  pytestCheckHook,
   pythonOlder,
   importlib-resources,
 }:
@@ -26,6 +30,12 @@ buildPythonPackage rec {
     lib.optionals (pythonOlder "3.7") [ importlib-resources ]
     ++ lib.optionals (pythonOlder "3.8") [ typing-extensions ];
 
+  nativeCheckInputs = [
+    git
+    pytestCheckHook
+  ];
+  checkInputs = coverage.optional-dependencies.toml ++ [ pkg-metadata ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
