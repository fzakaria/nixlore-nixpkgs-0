From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] azure-cli-extensions.serial-console: relax websocket-client dependency
Date: Sun, 25 Oct 2026 09:18:03 +0000
Message-ID: <578708.patch.14a1c5625490@nixpkgs.nixlore.dev>
In-Reply-To: <578708@nixpkgs.nixlore.dev>
References: <578708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578708/commits/14a1c562549050d57e29c75f890433f5907da80a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The extension pins websocket-client==1.3.1 (1.8.0 in the latest beta),
which fails the runtime dependency check against 1.9.0.

https://hydra.nixos.org/build/349636745

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index d94025fa4693..e8471012ed52 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -315,6 +315,7 @@
     propagatedBuildInputs = with python3Packages; [
       websocket-client
     ];
+    pythonRelaxDeps = [ "websocket-client" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
