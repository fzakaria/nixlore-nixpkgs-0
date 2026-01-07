From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] responder: migrate to finalAttrs
Date: Wed, 07 Jan 2026 03:58:46 +0000
Message-ID: <477622.patch.9426833288fa@nixpkgs.nixlore.dev>
In-Reply-To: <477622@nixpkgs.nixlore.dev>
References: <477622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477622/commits/9426833288fa92a7720c8c50b334a401d4215512
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/responder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/responder/package.nix b/pkgs/by-name/re/responder/package.nix
index 3902b4aa041e..f7de394fc9f4 100644
--- a/pkgs/by-name/re/responder/package.nix
+++ b/pkgs/by-name/re/responder/package.nix
@@ -5,7 +5,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "responder";
   version = "3.2.0.0";
   format = "other";
@@ -13,7 +13,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "lgandx";
     repo = "Responder";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2E1V5rnIvshSYV7F1iMr/1yGdSGQRCUdEwsTzJvVhaw=";
   };
 
@@ -55,4 +55,4 @@ python3.pkgs.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "responder";
   };
-}
+})
