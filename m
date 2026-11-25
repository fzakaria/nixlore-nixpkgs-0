From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.arcdata: fix build
Date: Wed, 25 Nov 2026 17:52:59 +0000
Message-ID: <593189.patch.d5712c86a305@nixpkgs.nixlore.dev>
In-Reply-To: <593189@nixpkgs.nixlore.dev>
References: <593189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593189/commits/d5712c86a30590b85aeeb84a39ab071fded4d645
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit f4928c371ec53b7b944d17dbe00e1d4c226e2ba3)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index b0bc787999af..f64728c23c49 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -100,6 +100,7 @@
     hash = "sha256-/ejgjd/O37GtS6/+gzsscImoLllaDYCl2LS8m+pulTw=";
     description = "Tools for managing ArcData";
     propagatedBuildInputs = with python3Packages; [
+      colorama
       jinja2
       jsonpatch
       jsonpath-ng
@@ -110,6 +111,9 @@
       pydash
       regex
     ];
+    # The wheel pins every dependency exactly and lists msrestazure, which it never imports.
+    pythonRelaxDeps = true;
+    pythonRemoveDeps = [ "msrestazure" ];
     meta.maintainers = with lib.maintainers; [ techknowlogick ];
   };
 
