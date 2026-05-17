From: "Haonan Chen" <chn@chn.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.monty: 2025.3.3 -> 2026.2.18
Date: Sun, 17 May 2026 06:58:52 +0000
Message-ID: <521171.patch.41833f45cbaf@nixpkgs.nixlore.dev>
In-Reply-To: <521171@nixpkgs.nixlore.dev>
References: <521171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521171/commits/41833f45cbaf5342c89605a859960b8df92edf57
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monty/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monty/default.nix b/pkgs/development/python-modules/monty/default.nix
index 1ee9626ab6e5..189b427e6dca 100644
--- a/pkgs/development/python-modules/monty/default.nix
+++ b/pkgs/development/python-modules/monty/default.nix
@@ -37,14 +37,14 @@
 
 buildPythonPackage rec {
   pname = "monty";
-  version = "2025.3.3";
+  version = "2026.2.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "materialsvirtuallab";
     repo = "monty";
     tag = "v${version}";
-    hash = "sha256-3UoACKJtPm2BrkJP8z7BFrh3baRyL/S3VwCG3K8AQn0=";
+    hash = "sha256-rbbRshQyOhGqnP+YBoVgi2Me87+BBmtXcmgBc0cEucA=";
   };
 
   build-system = [
@@ -101,6 +101,9 @@ buildPythonPackage rec {
     tqdm
   ];
 
+  # https://github.com/materialyzeai/monty/issues/788
+  disabledTests = [ "test_pandas" ];
+
   pythonImportsCheck = [ "monty" ];
 
   meta = {
