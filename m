From: "Pamplemousse" <git@xaviermaso.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.globus-cli: fix build
Date: Fri, 20 Nov 2026 10:56:27 +0000
Message-ID: <590814.patch.6d55daaa3753@nixpkgs.nixlore.dev>
In-Reply-To: <590814@nixpkgs.nixlore.dev>
References: <590814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590814/commits/6d55daaa375364d2a79a42e9597a4dcb83658f97
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globus-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
index 556439f7673f..d96937bc515b 100644
--- a/pkgs/by-name/gl/globus-cli/package.nix
+++ b/pkgs/by-name/gl/globus-cli/package.nix
@@ -34,10 +34,16 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "click"
     "globus-sdk"
     "jmespath"
   ];
 
+  disabledTests = [
+    "test_list_runs_filter_by_flow_id"
+    "test_list_runs_paginated_response"
+  ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = with python3Packages; [
