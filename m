From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tracerite: enable tests
Date: Tue, 24 Feb 2026 20:59:31 +0000
Message-ID: <493785.patch.6e36994b73a3@nixpkgs.nixlore.dev>
In-Reply-To: <493785@nixpkgs.nixlore.dev>
References: <493785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493785/commits/6e36994b73a3ec993c6b07608954d235d452d53c
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tracerite/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
index 6133ab920dfe..74efb182bfd9 100644
--- a/pkgs/development/python-modules/tracerite/default.nix
+++ b/pkgs/development/python-modules/tracerite/default.nix
@@ -6,6 +6,9 @@
   hatch-vcs,
   html5tagger,
   python,
+  pytestCheckHook,
+  beautifulsoup4,
+  torch,
 }:
 
 buildPythonPackage rec {
@@ -33,8 +36,11 @@ buildPythonPackage rec {
     cp tracerite/style.css $out/${python.sitePackages}/tracerite
   '';
 
-  # no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    pytestCheckHook
+    beautifulsoup4
+    torch
+  ];
 
   pythonImportsCheck = [ "tracerite" ];
 
