From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli-extensions.k8s-extension: relax kubernetes and oras dependencies
Date: Wed, 25 Nov 2026 12:56:51 +0000
Message-ID: <593051.patch.9d3c80c73169@nixpkgs.nixlore.dev>
In-Reply-To: <593051@nixpkgs.nixlore.dev>
References: <593051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593051/commits/9d3c80c73169bc6752df69a4eaa567da828aaa0d
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index a2a596fc232b..b7f448ff8d37 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -245,6 +245,10 @@
     url = "https://azcliprod.blob.core.windows.net/cli-extensions/k8s_extension-${version}-py3-none-any.whl";
     hash = "sha256-gyQxHfsXd+V6w2jMBNiYpE1MrqFeHei9RlsVhXgOjW8=";
     description = "Microsoft Azure Command-Line Tools K8s-extension Extension";
+    pythonRelaxDeps = [
+      "kubernetes"
+      "oras"
+    ];
     propagatedBuildInputs = with python3Packages; [
       kubernetes
       oras
