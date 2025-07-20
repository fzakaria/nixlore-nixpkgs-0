From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pytr: run pytest tests
Date: Sun, 20 Jul 2025 12:53:33 +0000
Message-ID: <426918.patch.1c6b10d4a583@nixpkgs.nixlore.dev>
In-Reply-To: <426918@nixpkgs.nixlore.dev>
References: <426918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426918/commits/1c6b10d4a58335a35fe1f4338cbb9b47aba15628
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pytr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/py/pytr/package.nix b/pkgs/by-name/py/pytr/package.nix
index d75918a0a005..5395c2c883c7 100644
--- a/pkgs/by-name/py/pytr/package.nix
+++ b/pkgs/by-name/py/pytr/package.nix
@@ -44,7 +44,10 @@ python3Packages.buildPythonApplication rec {
       --zsh <($out/bin/pytr completion zsh)
   '';
 
-  nativeCheckInputs = [ versionCheckHook ];
+  nativeCheckInputs = [
+    versionCheckHook
+    python3Packages.pytestCheckHook
+  ];
 
   versionCheckProgramArg = "--version";
 
