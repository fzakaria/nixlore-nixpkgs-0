From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 4.3.1 -> 4.3.3
Date: Tue, 16 Sep 2025 21:48:00 +0000
Message-ID: <443575.patch.909d40d69e84@nixpkgs.nixlore.dev>
In-Reply-To: <443575@nixpkgs.nixlore.dev>
References: <443575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443575/commits/909d40d69e84e0019ae95f2eb6e7c14a4e0a1e25
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index 3457085148f5..5c25b9ebaabf 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -23,11 +23,12 @@
   uvicorn,
   requests,
   prometheus-client,
+  shtab,
 }:
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "4.3.1";
+  version = "4.3.3";
   pyproject = true;
 
   disabled = isPyPy || pythonOlder "3.9";
@@ -36,7 +37,7 @@ buildPythonApplication rec {
     owner = "nicolargo";
     repo = "glances";
     tag = "v${version}";
-    hash = "sha256-KaH2dV9bOtBZkfbIGIgQS8vL39XwSyatSjclcXpeVGM=";
+    hash = "sha256-RmGbd8Aa2jJ2DMrBUUoa8mPBa6bGnQd0s0y3p/zP0ng=";
   };
 
   build-system = [ setuptools ];
@@ -66,6 +67,7 @@ buildPythonApplication rec {
     jinja2
     which
     prometheus-client
+    shtab
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux hddtemp;
 
