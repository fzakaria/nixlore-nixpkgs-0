From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "open-webui: fix mcp dependency"
Date: Thu, 29 Oct 2026 20:40:19 +0000
Message-ID: <580672.patch.e87467bd5e51@nixpkgs.nixlore.dev>
In-Reply-To: <580672@nixpkgs.nixlore.dev>
References: <580672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580672/commits/e87467bd5e51f2b228d0f87fa87793aa050ce852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1476175c7f661b20ab47d0fcfaa27de36e450ba1 because
versioned attributes aren't allowed in Python package dependencies.
---
 pkgs/by-name/op/open-webui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 82aee43dccbb..f8479f58d5e3 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -136,7 +136,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       loguru
       lxml
       markdown
-      mcp_1
+      mcp
       msoffcrypto-tool
       nltk
       onnxruntime
