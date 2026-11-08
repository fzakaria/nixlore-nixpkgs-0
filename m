From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.containerapp: relax Kubernetes version pin
Date: Sun, 08 Nov 2026 21:04:01 +0000
Message-ID: <585108.patch.76f304afc027@nixpkgs.nixlore.dev>
In-Reply-To: <585108@nixpkgs.nixlore.dev>
References: <585108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585108/commits/76f304afc0270b535fa0aae6d6f74dc0327d432c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.1-sol)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b39d18072307..d79d18be612e 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -222,6 +222,7 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/containerapp-${version}-py2.py3-none-any.whl";
     hash = "sha256-Br/cfKFTkqcjGRCXAbHqfwTe4g49F3zbj/tzp/O+giI=";
     description = "Microsoft Azure Command-Line Tools Containerapp Extension";
+    pythonRelaxDeps = [ "kubernetes" ];
     propagatedBuildInputs = with python3Packages; [
       docker
       pycomposefile
