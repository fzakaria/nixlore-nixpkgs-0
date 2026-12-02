From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-relay: Fairfax HD can/should expose a webfont
Date: Wed, 02 Dec 2026 14:08:29 +0000
Message-ID: <596615.patch.1d6b41ef305a@nixpkgs.nixlore.dev>
In-Reply-To: <596615@nixpkgs.nixlore.dev>
References: <596615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596615/commits/1d6b41ef305a7269fcd54ff1d75105de437de187
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

doesn’t seem open-relay fonts allow it, so make it a switch
---
 pkgs/data/fonts/open-relay/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/open-relay/default.nix b/pkgs/data/fonts/open-relay/default.nix
index 310461aab4db..ed9776937829 100644
--- a/pkgs/data/fonts/open-relay/default.nix
+++ b/pkgs/data/fonts/open-relay/default.nix
@@ -8,11 +8,17 @@
 let
   mkOpenRelayTypeface =
     name:
-    { directory, meta }:
+    {
+      directory,
+      meta,
+      webfont ? false,
+    }:
     stdenvNoCC.mkDerivation (finalAttrs: {
       pname = "open-relay-${name}";
       version = "2026-09-21";
 
+      outputs = [ "out" ] ++ lib.optional webfont "webfont";
+
       src = fetchFromGitHub {
         owner = "kreativekorp";
         repo = "open-relay";
@@ -72,6 +78,7 @@ lib.mapAttrs mkOpenRelayTypeface {
 
   fairfax-hd = {
     directory = "FairfaxHD";
+    webfont = true;
     meta = {
       homepage = "https://www.kreativekorp.com/software/fonts/fairfaxhd/";
       description = "Halfwidth scalable monospace font supporting many Unicode blocks & script as well as constructed scripts";
