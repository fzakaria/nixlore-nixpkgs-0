From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/68] whisper-ctranslate2: refactor
Date: Fri, 06 Feb 2026 21:30:37 +0000
Message-ID: <487760.patch.cedf0c441595@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/cedf0c441595712ad857d3e195a2a9e88e53d737
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/wh/whisper-ctranslate2/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
index 083dd675b123..100c6839c8a7 100644
--- a/pkgs/by-name/wh/whisper-ctranslate2/package.nix
+++ b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
@@ -6,18 +6,16 @@
   fetchFromGitHub,
   nix-update-script,
 }:
-let
+
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whisper-ctranslate2";
   version = "0.5.6";
-in
-python3Packages.buildPythonApplication {
-  inherit pname version;
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Softcatala";
     repo = "whisper-ctranslate2";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-IgHTSOlF6fBX0oLWejKO5510e9M7ZTQf4CiIlb2xalM=";
   };
 
@@ -51,9 +49,9 @@ python3Packages.buildPythonApplication {
   meta = {
     description = "Whisper command line client compatible with original OpenAI client based on CTranslate2";
     homepage = "https://github.com/Softcatala/whisper-ctranslate2";
-    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${version}";
+    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ happysalada ];
     mainProgram = "whisper-ctranslate2";
   };
-}
+})
