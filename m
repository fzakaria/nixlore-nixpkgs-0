From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] azure-cli-extensions.cloud-service: relax azure-mgmt-compute
Date: Wed, 25 Nov 2026 15:41:19 +0000
Message-ID: <593138.patch.ba534d835414@nixpkgs.nixlore.dev>
In-Reply-To: <593138@nixpkgs.nixlore.dev>
References: <593138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593138/commits/ba534d835414bed86c665a08a45440e724845588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..d258bb7c123c 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -168,9 +168,8 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/cloud_service-1.0.1-py3-none-any.whl";
     hash = "sha256-9rLYCn6rO6vTGFdBtGfgHQwceKbtf/t48DG4dQBzc+Q=";
     description = "Microsoft Azure Command-Line Tools ComputeManagementClient Extension";
-    propagatedBuildInputs = with python3Packages; [
-      azure-mgmt-compute
-    ];
+    pythonRelaxDeps = [ "azure-mgmt-compute" ];
+    propagatedBuildInputs = with python3Packages; [ azure-mgmt-compute ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
