From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-meta: use finalAttrs
Date: Tue, 17 Nov 2026 05:56:00 +0000
Message-ID: <589344.patch.48aa1ef2af5d@nixpkgs.nixlore.dev>
In-Reply-To: <589344@nixpkgs.nixlore.dev>
References: <589344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589344/commits/48aa1ef2af5d53d22d8246167f57ece2ee74713d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 08a78ab6f54d..6e7207d687e6 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -13,7 +13,7 @@
   withGoolm ? false,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "mautrix-meta";
   version = "26.11";
   tag = "v0.2611.0";
@@ -26,7 +26,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "meta";
-    inherit tag;
+    inherit (finalAttrs) tag;
     hash = "sha256-cyA8zi+jrOC6SCRXSb2RNmqpZkpVzXShrHnCCoxPwJs=";
   };
 
@@ -39,7 +39,7 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X"
-    "main.Tag=${tag}"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
   passthru = {
@@ -63,4 +63,4 @@ buildGoModule rec {
     ];
     mainProgram = "mautrix-meta";
   };
-}
+})
