From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.attestation: 1.0.0 -> 1.0.2
Date: Wed, 25 Nov 2026 17:52:32 +0000
Message-ID: <593188.patch.d6ebac33ee01@nixpkgs.nixlore.dev>
In-Reply-To: <593188@nixpkgs.nixlore.dev>
References: <593188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593188/commits/d6ebac33ee0187231059ae47976b202c28922897
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit febc80bbd5526597bd1a3f489b86f54d657c9856)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..c4f3df30b0f0 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -115,13 +115,15 @@
 
   attestation = mkAzExtension {
     pname = "attestation";
-    version = "1.0.0";
-    url = "https://azcliprod.blob.core.windows.net/cli-extensions/attestation-1.0.0-py3-none-any.whl";
-    hash = "sha256-5YJ3wpIhTjsKHmbeXFI0De3yX1x8NWRgsgJZ1frO70Y=";
+    version = "1.0.2";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/attestation-1.0.2-py3-none-any.whl";
+    hash = "sha256-NYSYItwXqlaMt34cyowVNnPOd9XB/eW6Evun5jROH5I=";
     description = "Microsoft Azure Command-Line Tools AttestationManagementClient Extension";
     propagatedBuildInputs = with python3Packages; [
       pyjwt
     ];
+    # pinned to pyjwt~=2.13.0, but works with newer pyjwt
+    pythonRelaxDeps = [ "pyjwt" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
