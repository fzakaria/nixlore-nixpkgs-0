From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pleroma-bot: modernize
Date: Mon, 20 Jul 2026 21:06:18 +0000
Message-ID: <543975.patch.12fb062335d4@nixpkgs.nixlore.dev>
In-Reply-To: <543975@nixpkgs.nixlore.dev>
References: <543975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543975/commits/12fb062335d4ebf71773fbd31de98a1db9150072
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pleroma-bot/default.nix          | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
index 282b22df7693..1589a25cceb2 100644
--- a/pkgs/development/python-modules/pleroma-bot/default.nix
+++ b/pkgs/development/python-modules/pleroma-bot/default.nix
@@ -8,21 +8,24 @@
   requests-oauthlib,
   requests,
   pyaml,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pleroma-bot";
   version = "0.8.6";
-  format = "setuptools";
+  pyproject = true;
+  build-system = [ setuptools ];
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "robertoszek";
     repo = "pleroma-bot";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-vJxblpf3NMSyYMHeWG7vHP5AeluTtMtVxOsHgvGDHeA=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyaml
     requests
     requests-oauthlib
@@ -43,4 +46,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ robertoszek ];
   };
-}
+})
