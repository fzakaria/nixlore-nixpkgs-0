From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio-client: fix eval
Date: Sun, 01 Nov 2026 02:15:42 +0000
Message-ID: <581619.patch.0815d550560e@nixpkgs.nixlore.dev>
In-Reply-To: <581619@nixpkgs.nixlore.dev>
References: <581619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581619/commits/0815d550560e5e26f1e1f5075387174e921dda10
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken since b80ce62850a74b8d5c1428e675a33862fc471373, which flags
`enabledTestPaths = [ ];` as a "problem".
---
 pkgs/development/python-modules/gradio/client.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index c0eb89103f10..ad9dcb29725e 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -129,7 +129,7 @@ buildPythonPackage (finalAttrs: {
       doInstallCheck = false;
       doCheck = false;
       preCheck = "";
-      enabledTestPaths = [ ];
+      enabledTestPaths = null;
       disabledTestMarks = [ ];
       disabledTests = [ ];
       pythonImportsCheck = null;
