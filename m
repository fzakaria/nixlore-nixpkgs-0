From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] globus-cli: relax jmespath bound
Date: Sat, 23 May 2026 04:55:36 +0000
Message-ID: <523238.patch.01b4a7537193@nixpkgs.nixlore.dev>
In-Reply-To: <523238@nixpkgs.nixlore.dev>
References: <523238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523238/commits/01b4a7537193c051ba6d075e55d0289f632c18ed
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globus-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/globus-cli/package.nix b/pkgs/by-name/gl/globus-cli/package.nix
index 35d9cd5e1d5c..556439f7673f 100644
--- a/pkgs/by-name/gl/globus-cli/package.nix
+++ b/pkgs/by-name/gl/globus-cli/package.nix
@@ -33,7 +33,10 @@ python3Packages.buildPythonApplication rec {
     requests
   ];
 
-  pythonRelaxDeps = [ "globus-sdk" ];
+  pythonRelaxDeps = [
+    "globus-sdk"
+    "jmespath"
+  ];
 
   nativeBuildInputs = [ installShellFiles ];
 
