From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: fix import of ResourceManagementClient
Date: Wed, 09 Dec 2026 16:55:46 +0000
Message-ID: <599929.patch.a1ab937eab88@nixpkgs.nixlore.dev>
In-Reply-To: <599929@nixpkgs.nixlore.dev>
References: <599929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599929/commits/a1ab937eab88aa2bcda372b94a36323f66653858
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prowler/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 60b824b52dba..2d62f3ee8f29 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -21,6 +21,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "hatchling==1.32.0" "hatchling"
+    substituteInPlace prowler/providers/azure/azure_provider.py \
+      --replace-fail \
+        "from azure.mgmt.resource import ResourceManagementClient" \
+        "from azure.mgmt.resource.resources import ResourceManagementClient"
   '';
 
   pythonRelaxDeps = true;
