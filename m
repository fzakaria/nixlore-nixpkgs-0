From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyqwikswitch: 1.0.2 -> 1.0.4
Date: Mon, 02 Mar 2026 20:29:21 +0000
Message-ID: <495944.patch.b151c4bce56e@nixpkgs.nixlore.dev>
In-Reply-To: <495944@nixpkgs.nixlore.dev>
References: <495944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495944/commits/b151c4bce56e1e540ab46d7131e9d563659aae64
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kellerza/pyqwikswitch/compare/v1.0.2...v1.0.4

Changelog: https://github.com/kellerza/pyqwikswitch/blob/v1.0.4/CHANGELOG.md
---
 pkgs/development/python-modules/pyqwikswitch/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index 5f7ceb36511c..2a523d8bc289 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyqwikswitch";
-  version = "1.0.2";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kellerza";
     repo = "pyqwikswitch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yx3rCPVuhsemAtFuEhPvFPHOFm2UWrXmWF3d/ZtPGo8=";
+    hash = "sha256-QSwXr7qHTjSJeWBm/DhnFohzcSQvfdhpWIydHYUWf34=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv-build>=0.8.20,<0.9" uv-build
+      --replace-fail "uv-build>=0.8.20,<0.11" uv-build
   '';
 
   build-system = [ uv-build ];
