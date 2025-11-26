From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] aider-chat: fix build with litellm 1.80.0
Date: Wed, 26 Nov 2025 21:10:15 +0000
Message-ID: <465375.patch.8cfaa27f0261@nixpkgs.nixlore.dev>
In-Reply-To: <465375@nixpkgs.nixlore.dev>
References: <465375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465375/commits/8cfaa27f026115ffedfb9be1c2e5fc045b3ba927
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ai/aider-chat/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ai/aider-chat/package.nix b/pkgs/by-name/ai/aider-chat/package.nix
index bf3cfc8d4f8e..a53fda1cb47e 100644
--- a/pkgs/by-name/ai/aider-chat/package.nix
+++ b/pkgs/by-name/ai/aider-chat/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python312Packages,
   fetchFromGitHub,
+  fetchpatch,
   replaceVars,
   gitMinimal,
   portaudio,
@@ -151,6 +152,13 @@ let
       (replaceVars ./fix-flake8-invoke.patch {
         flake8 = lib.getExe python3Packages.flake8;
       })
+
+      # https://github.com/Aider-AI/aider/pull/4671
+      (fetchpatch {
+        name = "add-new-exceptions-to-LiteLLMExceptions.patch";
+        url = "https://github.com/Aider-AI/aider/commit/7201abc56539ae8ee2bf4ea0926f584c9ec5558c.patch";
+        hash = "sha256-bjL9nbEQGGNkFczm1hDOMP3b48eRJk17zcivXjOdVnw=";
+      })
     ];
 
     disabledTestPaths = [
