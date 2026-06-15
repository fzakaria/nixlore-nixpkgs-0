From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.volvooncall: modernize
Date: Mon, 15 Jun 2026 16:50:55 +0000
Message-ID: <532017.patch.3c87485efdac@nixpkgs.nixlore.dev>
In-Reply-To: <532017@nixpkgs.nixlore.dev>
References: <532017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532017/commits/3c87485efdac5778710383c5fa9d36bf45f94544
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/volvooncall/default.nix           | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index eb87829a3382..ccb531b46691 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -14,15 +14,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "volvooncall";
   version = "0.10.4";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "molobrakos";
     repo = "volvooncall";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-xr3g93rt3jvxVZrZY7cFh5eBP3k0arsejsgvx8p5EV4=";
   };
 
@@ -56,16 +58,16 @@ buildPythonPackage rec {
     pytest-asyncio_0
     pytestCheckHook
   ]
-  ++ optional-dependencies.mqtt;
+  ++ finalAttrs.passthru.optional-dependencies.mqtt;
 
   pythonImportsCheck = [ "volvooncall" ];
 
   meta = {
     description = "Retrieve information from the Volvo On Call web service";
     homepage = "https://github.com/molobrakos/volvooncall";
-    changelog = "https://github.com/molobrakos/volvooncall/releases/tag/v${version}";
+    changelog = "https://github.com/molobrakos/volvooncall/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.unlicense;
     mainProgram = "voc";
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
