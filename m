From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] multiqc: relax kaleido dependency
Date: Sat, 25 Oct 2025 03:18:06 +0000
Message-ID: <455432.patch.fde81f9bae8f@nixpkgs.nixlore.dev>
In-Reply-To: <455432@nixpkgs.nixlore.dev>
References: <455432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455432/commits/fde81f9bae8f6cd9cb9011b65805e2eded922676
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mu/multiqc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index e129ecf709d5..5cbb4dfabe34 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -46,6 +46,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     setuptools
   ];
 
+  pythonRelaxDeps = [ "kaleido" ];
+
   dependencies = with python3Packages; [
     boto3
     click
