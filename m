From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.fastjsonschema: fix build for structuredAttrs
Date: Mon, 09 Feb 2026 21:54:43 +0000
Message-ID: <488875.patch.d33cbda057dc@nixpkgs.nixlore.dev>
In-Reply-To: <488875@nixpkgs.nixlore.dev>
References: <488875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488875/commits/d33cbda057dcca0f00da1e0680abd5e0533e16ff
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastjsonschema/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastjsonschema/default.nix b/pkgs/development/python-modules/fastjsonschema/default.nix
index 06bd32160127..fbf17c993198 100644
--- a/pkgs/development/python-modules/fastjsonschema/default.nix
+++ b/pkgs/development/python-modules/fastjsonschema/default.nix
@@ -27,7 +27,8 @@ buildPythonPackage rec {
   disabledTests = [
     "benchmark"
     # these tests require network access
-    "remote ref"
+    "remote"
+    "ref"
     "definitions"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
