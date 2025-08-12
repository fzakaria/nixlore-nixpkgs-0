From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/19] _64gram: 1.1.58 -> 1.1.77
Date: Tue, 12 Aug 2025 19:38:20 +0000
Message-ID: <433177.patch.83df81696f71@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/83df81696f71fe3f05ddeff1cbbdf4040b3dd80f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9aef52d30a089919e2c55b4a32f0efc5c5206fe2)
---
 pkgs/by-name/_6/_64gram/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 159e3c743907..ea21b2742187 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   telegram-desktop,
   alsa-lib,
   jemalloc,
@@ -16,26 +15,16 @@ telegram-desktop.override {
   inherit withWebkit;
   unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: rec {
     pname = "64gram-unwrapped";
-    version = "1.1.58";
+    version = "1.1.77";
 
     src = fetchFromGitHub {
       owner = "TDesktop-x64";
       repo = "tdesktop";
       tag = "v${version}";
-      hash = "sha256-RHybrvm5p8BUt5StT/NuR76f2y1CCICirTMjdeRLtkY=";
+      hash = "sha256-qpL/OCcFi9WRfFhfDLbaHzybTBG5WmcV1I+jsFJISYM=";
       fetchSubmodules = true;
     };
 
-    patches = [
-      (fetchpatch {
-        # https://github.com/desktop-app/lib_base/pull/268
-        url = "https://github.com/desktop-app/lib_base/commit/c952da37294b958e896b27528e7834f0892faa0a.patch";
-        extraPrefix = "Telegram/lib_base/";
-        stripLen = 1;
-        hash = "sha256-xiq8WLAiSZwpvdyK5JbRAdQ9us93+9oMmeMBqVb1TbI=";
-      })
-    ];
-
     buildInputs = (old.buildInputs or [ ]) ++ [
       alsa-lib
       jemalloc
