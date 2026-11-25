From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.arcappliance: fix build
Date: Wed, 25 Nov 2026 17:52:11 +0000
Message-ID: <593187.patch.45065fd028d4@nixpkgs.nixlore.dev>
In-Reply-To: <593187@nixpkgs.nixlore.dev>
References: <593187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593187/commits/45065fd028d47eba312a8898df59f8aa10587813
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 278bd3eae901e6fc83e484544f6ed89f9031d3b9)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..fbe4378dbd57 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -86,6 +86,10 @@
     url = "https://arcplatformcliextprod.z13.web.core.windows.net/arcappliance-1.6.0-py2.py3-none-any.whl";
     hash = "sha256-1VTKp4R6ohI4C9QsZgAabJJMnkTycEQF7DDshw/7Qkw=";
     description = "Microsoft Azure Command-Line Tools Arcappliance Extension";
+    pythonRelaxDeps = [
+      "jsonschema"
+      "kubernetes"
+    ];
     propagatedBuildInputs = with python3Packages; [
       jsonschema
       kubernetes
