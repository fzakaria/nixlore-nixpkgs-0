From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] home-assistant.python.pkgs.hass-web-proxy-lib: 0.0.7 -> 0.0.8
Date: Thu, 07 May 2026 00:46:05 +0000
Message-ID: <517493.patch.409f8e2a008c@nixpkgs.nixlore.dev>
In-Reply-To: <517493@nixpkgs.nixlore.dev>
References: <517493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517493/commits/409f8e2a008cd97c80621b0b15097294d61e1f77
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hass-web-proxy-lib/default.nix             | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
index 0292eedc5a6e..b7b40ddfb025 100644
--- a/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/hass-web-proxy-lib/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
 
   # build-system
   poetry-core,
@@ -24,24 +23,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hass-web-proxy-lib";
-  version = "0.0.7";
+  version = "0.0.8";
   pyproject = true;
 
   # no tags on git
   src = fetchPypi {
     pname = "hass_web_proxy_lib";
     inherit (finalAttrs) version;
-    hash = "sha256-bhz71tNOpZ+4tSlndS+UbC3w2WW5+dAMtpk7TnnFpuQ=";
+    hash = "sha256-H9C8jwJeR6skvCVn8jeaWqmIL0fmcab+/BQ5SzUIt00=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      name = "add-missing-build-system.patch";
-      url = "https://github.com/dermotduffy/hass-web-proxy-lib/commit/0eed7a57f503fc552948a45e7f490ddaff711896.patch";
-      hash = "sha256-ccOdhA0NhlTmdA51sNdB357Xh13E4PsLlvUTU4GQ9jk=";
-    })
-  ];
-
   build-system = [ poetry-core ];
 
   dependencies = [ aiohttp ];
@@ -55,11 +46,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # https://github.com/dermotduffy/hass-web-proxy-lib/issues/65
-    "test_proxy_view_aiohttp_read_error"
-  ];
-
   pythonImportsCheck = [
     "hass_web_proxy_lib"
   ];
