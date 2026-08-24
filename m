From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tgpt: 2.12.0 -> 2.13.0
Date: Mon, 24 Aug 2026 22:09:07 +0000
Message-ID: <556234.patch.65b45122ccc0@nixpkgs.nixlore.dev>
In-Reply-To: <556234@nixpkgs.nixlore.dev>
References: <556234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556234/commits/65b45122ccc03123e2f8e36aeed298cc5ffe3c5e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aandrew-me/tgpt/releases/tag/v2.13.0
---
 pkgs/by-name/tg/tgpt/package.nix | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tg/tgpt/package.nix b/pkgs/by-name/tg/tgpt/package.nix
index 71a8770767c0..38b49891d03e 100644
--- a/pkgs/by-name/tg/tgpt/package.nix
+++ b/pkgs/by-name/tg/tgpt/package.nix
@@ -7,33 +7,35 @@
 
 buildGoModule (finalAttrs: {
   pname = "tgpt";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromGitHub {
     owner = "aandrew-me";
     repo = "tgpt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bIIWzXdLneXQSwAGIAYv5GaSc9vtFIrOCscCt9qLZWs=";
+    hash = "sha256-70BbII+cK9s+5yIFmpUV3pNqiTPSWfwLbrwNvvjkXrA=";
   };
 
-  vendorHash = "sha256-9uQvS6XZ3iEjtF9jygPLPJJwCiWaXzTrkjdANlvll+o=";
+  vendorHash = "sha256-oh1qKEmWoWK9fXgSfbHFgM8TWD14xNNRFw+YgqnXt00=";
 
   buildInputs = [ libx11 ];
 
-  ldflags = [
-    "-s"
-    "-w"
-  ];
+  ldflags = [ "-s" ];
 
-  preCheck = ''
-    # Remove test which need network access
-    rm src/providers/koboldai/koboldai_test.go
-  '';
+  checkFlags =
+    let
+      skippedTests = [
+        "TestDetectPackageManager/Scoop_on_Windows"
+        "TestDetectPackageManager/Chocolatey_on_Windows"
+        "TestRequest"
+      ];
+    in
+    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   meta = {
     description = "ChatGPT in terminal without needing API keys";
     homepage = "https://github.com/aandrew-me/tgpt";
-    changelog = "https://github.com/aandrew-me/tgpt/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/aandrew-me/tgpt/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "tgpt";
