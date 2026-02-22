From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] blivet: add LVM module import check
Date: Sun, 22 Feb 2026 09:30:44 +0000
Message-ID: <492981.patch.a8dd44432d4b@nixpkgs.nixlore.dev>
In-Reply-To: <492981@nixpkgs.nixlore.dev>
References: <492981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492981/commits/a8dd44432d4bace9cb4e94a8f45de8f1403eb261
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regression test for #492586.
---
 pkgs/development/python-modules/blivet/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix
index ed479643ca94..4aba45a772b4 100644
--- a/pkgs/development/python-modules/blivet/default.nix
+++ b/pkgs/development/python-modules/blivet/default.nix
@@ -86,7 +86,10 @@ buildPythonPackage rec {
     stratisd
   ];
 
-  pythonImportsCheck = [ "blivet" ];
+  pythonImportsCheck = [
+    "blivet"
+    "blivet.devicelibs.lvm"
+  ];
 
   # Even unit tests require a system D-Bus.
   # TODO: Write a NixOS VM test?
