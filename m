From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.curlify: modernize
Date: Mon, 07 Sep 2026 12:09:52 +0000
Message-ID: <560870.patch.8faed9623f32@nixpkgs.nixlore.dev>
In-Reply-To: <560870@nixpkgs.nixlore.dev>
References: <560870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560870/commits/8faed9623f323053851dea6beec43e71ce72c3e4
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/curlify/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/curlify/default.nix b/pkgs/development/python-modules/curlify/default.nix
index bfe658f32b65..7d591e4c2730 100644
--- a/pkgs/development/python-modules/curlify/default.nix
+++ b/pkgs/development/python-modules/curlify/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage {
   version = "2.2.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ofw";
     repo = "curlify";
@@ -22,6 +24,8 @@ buildPythonPackage {
 
   dependencies = [ requests ];
 
+  pythonImportsCheck = [ "curlify" ];
+
   meta = {
     description = "Convert python requests request object to cURL command";
     homepage = "https://github.com/ofw/curlify";
