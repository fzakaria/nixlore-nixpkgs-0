From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makejinja: 2.8.1 -> 2.8.2
Date: Fri, 05 Dec 2025 08:40:29 +0000
Message-ID: <468035.patch.30a828137aac@nixpkgs.nixlore.dev>
In-Reply-To: <468035@nixpkgs.nixlore.dev>
References: <468035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468035/commits/30a828137aac5497a3e5b03049a9a7f0d24223e3
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mirkolenz/makejinja/releases/tag/v2.8.2
---
 pkgs/by-name/ma/makejinja/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/makejinja/package.nix b/pkgs/by-name/ma/makejinja/package.nix
index 94ef333a4ddb..22064b74b2ab 100644
--- a/pkgs/by-name/ma/makejinja/package.nix
+++ b/pkgs/by-name/ma/makejinja/package.nix
@@ -6,26 +6,26 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "makejinja";
-  version = "2.8.1";
+  version = "2.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mirkolenz";
     repo = "makejinja";
     tag = "v${version}";
-    hash = "sha256-vK5MJb4n3/NmkohpJ1shEexvjHlEAfwZJWy2oL+rzRk=";
+    hash = "sha256-TH4pgohh6yIgsPtsHnYSUr17Apk8C02KD+8sNO5GOf8=";
   };
 
-  build-system = with python3Packages; [ setuptools ];
+  build-system = with python3Packages; [ uv-build ];
 
   dependencies =
     with python3Packages;
     [
+      frozendict
       jinja2
       pyyaml
       rich-click
       typed-settings
-      immutables
     ]
     ++ typed-settings.optional-dependencies.attrs
     ++ typed-settings.optional-dependencies.cattrs
