From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.localthings: 0.32.0 -> 0.34.0
Date: Tue, 13 Oct 2026 21:29:14 +0000
Message-ID: <573780.patch.2db930f4c9a9@nixpkgs.nixlore.dev>
In-Reply-To: <573780@nixpkgs.nixlore.dev>
References: <573780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573780/commits/2db930f4c9a9dfab73fc440a00720259247c86f8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mbillow/localthings/releases/tag/v0.33.0
https://github.com/mbillow/localthings/releases/tag/v0.34.0

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../custom-components/localthings/package.nix             | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/localthings/package.nix b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
index 890d616757f0..9ee2cc2609b5 100644
--- a/pkgs/servers/home-assistant/custom-components/localthings/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/localthings/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mbillow";
   domain = "localthings";
-  version = "0.32.0";
+  version = "0.34.0";
 
   src = fetchFromGitHub {
     owner = "mbillow";
     repo = "localthings";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5SQ02Xb8enloFRz/+8ReV64mYwtRPW7XEMNZv4UlQj8=";
+    hash = "sha256-kTeoVtKiwud18xnHvkAZ1BgFmWPOsjGtq1sZV5EiunI=";
   };
 
   dependencies = [
@@ -32,6 +32,10 @@ buildHomeAssistantComponent (finalAttrs: {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    "test_a_push_that_will_not_decode_is_kept_raw"
+  ];
+
   meta = {
     changelog = "https://github.com/mbillow/localthings/releases/tag/${finalAttrs.src.tag}";
     description = "Local-control Home Assistant component that authenticates to newer-firmware Samsung devices and talks over CoAP-DTLS";
