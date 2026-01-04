From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/69] python3Packages.loguru-logging-intercept: use finalAttrs
Date: Sun, 04 Jan 2026 23:18:11 +0000
Message-ID: <476981.patch.6e8da7a2c5aa@nixpkgs.nixlore.dev>
In-Reply-To: <476981@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981/commits/6e8da7a2c5aa73a22ca9e880c468187526283a9c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loguru-logging-intercept/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/loguru-logging-intercept/default.nix b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
index 94b301120645..f7176f2ad558 100644
--- a/pkgs/development/python-modules/loguru-logging-intercept/default.nix
+++ b/pkgs/development/python-modules/loguru-logging-intercept/default.nix
@@ -6,7 +6,7 @@
   fetchPypi,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "loguru-logging-intercept";
   version = "0.1.5";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   # no tags on git
   src = fetchPypi {
     pname = "loguru_logging_intercept";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-WBA4vxMQ+7Bs2kivvTc+crvAHVHE3wWPSQgat6fF+YQ=";
   };
 
@@ -30,4 +30,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ sigmanificient ];
     license = lib.licenses.mit;
   };
-}
+})
