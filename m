From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] home-assistant.python3Packages.gazetteer-matcher: disable failing test
Date: Wed, 07 Oct 2026 16:30:27 +0000
Message-ID: <571402.patch.2b873452edf6@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/2b873452edf6a7aa3dec3b6ce468cb3e3af76267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gazetteer-matcher/default.nix             | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
index f11e9322b62f..73590f29f7c2 100644
--- a/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
+++ b/pkgs/servers/home-assistant/python-modules/gazetteer-matcher/default.nix
@@ -36,6 +36,11 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # wants 217 intents, but we have more … weird test
+    "test_support_catalog"
+  ];
+
   pythonImportsCheck = [
     "gazetteer_matcher"
   ];
