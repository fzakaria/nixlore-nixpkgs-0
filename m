From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-cli-extensions.k8s-configuration: relax pycryptodome dependency
Date: Sun, 25 Oct 2026 09:18:04 +0000
Message-ID: <578708.patch.bb875b0eed4c@nixpkgs.nixlore.dev>
In-Reply-To: <578708@nixpkgs.nixlore.dev>
References: <578708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578708/commits/bb875b0eed4c45fba4aec5f57dda9aecea6d2d6b
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension pins pycryptodome~=3.21.0, which fails the runtime
dependency check against 3.23.0. 2.3.0 is the latest version.

https://hydra.nixos.org/build/349636636

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index e8471012ed52..cf97a263bcb1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -270,6 +270,7 @@
       pycryptodome
       pyyaml
     ];
+    pythonRelaxDeps = [ "pycryptodome" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
