From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.connectedk8s: relax dependencies
Date: Wed, 25 Nov 2026 12:57:53 +0000
Message-ID: <593053.patch.813e1a2331c4@nixpkgs.nixlore.dev>
In-Reply-To: <593053@nixpkgs.nixlore.dev>
References: <593053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593053/commits/813e1a2331c4536f54406eb998159964d3e73473
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index a2a596fc232b..7f2ff39022a3 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -213,6 +213,12 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/connectedk8s-${version}-py2.py3-none-any.whl";
     hash = "sha256-Hl/+mS1Aj5Vsq2VFWrJuYmhXglt/wCr0ld67tK+tMak=";
     description = "Microsoft Azure Command-Line Tools Connectedk8s Extension";
+    pythonRelaxDeps = [
+      "azure-mgmt-hybridcompute"
+      "kubernetes"
+      "oras"
+      "pycryptodome"
+    ];
     propagatedBuildInputs = with python3Packages; [
       azure-graphrbac
       azure-mgmt-hybridcompute
