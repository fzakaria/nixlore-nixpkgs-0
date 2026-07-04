From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] home-assistant.intents: 2026.6.1 -> 2026.6.24
Date: Sat, 04 Jul 2026 22:50:30 +0000
Message-ID: <538525.patch.4da5c8f6d4b2@nixpkgs.nixlore.dev>
In-Reply-To: <538525@nixpkgs.nixlore.dev>
References: <538525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538525/commits/4da5c8f6d4b24246f796683a8c56d853bd0c7a80
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OHF-Voice/intents-package/releases/tag/2026.6.24
---
 pkgs/servers/home-assistant/intents.nix | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/pkgs/servers/home-assistant/intents.nix b/pkgs/servers/home-assistant/intents.nix
index 98b12fd38dbb..d61c4c01aa6b 100644
--- a/pkgs/servers/home-assistant/intents.nix
+++ b/pkgs/servers/home-assistant/intents.nix
@@ -19,37 +19,20 @@
   pytestCheckHook,
 }:
 
-let
-  intents = fetchFromGitHub {
-    owner = "OHF-Voice";
-    repo = "intents";
-    rev = "4178d174018d408209879c44e98aa150335a1656";
-    hash = "sha256-xMH3lZaI4sSvicSMFaGCeYlcr5SrhA8nB/krrN0kyQo=";
-  };
-in
-
 buildPythonPackage (finalAttrs: {
   pname = "home-assistant-intents";
-  version = "2026.6.1";
+  version = "2026.6.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OHF-Voice";
     repo = "intents-package";
     # https://github.com/OHF-Voice/intents-package/issues/14
-    tag = "2026.5.5";
+    tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-R6PPZSiDiFvB+lNxyuIHwMIgpQvVI0oqrucnw4jnYNU=";
+    hash = "sha256-fuVS+s3l/oStgrRdeLzHrzCr9cmFesq6sYV8EgNNsIo=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail '2026.5.5' '2026.6.1'
-
-    rm -rf intents
-    ln -sf ${intents} intents
-  '';
-
   build-system = [
     setuptools
 
