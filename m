From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.aksarc: 1.5.62 -> 1.5.117
Date: Wed, 25 Nov 2026 17:51:42 +0000
Message-ID: <593186.patch.7b71e2ed6589@nixpkgs.nixlore.dev>
In-Reply-To: <593186@nixpkgs.nixlore.dev>
References: <593186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593186/commits/7b71e2ed6589486a28b1e85185832487fef0fbdc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 8dcc985ef326f8778f6d47190d8c165af8f038f8)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..f0ef5a0eb53a 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -29,14 +29,18 @@
 
   aksarc = mkAzExtension {
     pname = "aksarc";
-    version = "1.5.62";
-    url = "https://hybridaksstorage.z13.web.core.windows.net/HybridAKS/CLI/aksarc-1.5.62-py3-none-any.whl";
-    hash = "sha256-PCy4SUbB4Vlj+fIwhufGwMJrrRehQr/W+QxAphTPnEk=";
+    version = "1.5.117";
+    url = "https://hybridaksstorage.z13.web.core.windows.net/HybridAKS/CLI/aksarc-1.5.117-py3-none-any.whl";
+    hash = "sha256-vRydbOjvQW1wPgOWwsIa5lPOjOcHdR976edWZyjfEhY=";
     description = "Microsoft Azure Command-Line Tools HybridContainerService Extension";
     propagatedBuildInputs = with python3Packages; [
+      asyncssh
+      certifi
       kubernetes
-      paramiko
+      urllib3
     ];
+    # pinned to asyncssh<2.24.0, but the APIs it uses are unchanged in 2.24
+    pythonRelaxDeps = [ "asyncssh" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
