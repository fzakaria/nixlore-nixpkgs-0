From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/87] python3Packages.nixos-test-driver: init
Date: Mon, 20 Jul 2026 10:41:10 +0000
Message-ID: <543801.patch.827cd7a18037@nixpkgs.nixlore.dev>
In-Reply-To: <543801@nixpkgs.nixlore.dev>
References: <543801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543801/commits/827cd7a1803786ccc446711e3904adf52aa9f60e
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initialize the `nixos-test-driver` and expose it as its own python
library.

This way importing the test driver into a python file, e.g:

```
testScript = ./test.py;
```

could be supported by editor integrations, lsp's, linters (ruff), and
typecheckers(ty).
---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 97d776f5369e..1c6d64140cac 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11753,6 +11753,10 @@ self: super: with self; {
     nixl = pkgs.nixl.override { python3Packages = self; };
   };
 
+  nixos-test-driver = toPythonModule (
+    callPackage ../../nixos/lib/test-driver { enableRuntimeDeps = false; }
+  );
+
   nixpkgs-plugin-update = callPackage ../development/python-modules/nixpkgs-plugin-update { };
 
   nixpkgs-pytools = callPackage ../development/python-modules/nixpkgs-pytools { };
