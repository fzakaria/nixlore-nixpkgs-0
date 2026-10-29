From: "peigongdsd" <peigong2013@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yggdrasil: 0.5.14 -> 0.5.15
Date: Thu, 29 Oct 2026 12:36:24 +0000
Message-ID: <580493.patch.bc5c872d6cd2@nixpkgs.nixlore.dev>
In-Reply-To: <580493@nixpkgs.nixlore.dev>
References: <580493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580493/commits/bc5c872d6cd25462eaf360f5029dbd3195470c77
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include the update from NixOS/nixpkgs#578426.

https://github.com/yggdrasil-network/yggdrasil-go/releases/tag/v0.5.15

Skip TestCurrentUserid and TestCommonUsername on Darwin. Both require
root, but resolve the build user's account before their non-root skip.
Sandboxed Darwin build UIDs may have no account database entry, causing
these tests to fail before reaching the skip. Keep all other tests enabled.

Co-authored-by: R. Ryantm <ryantm-bot@ryantm.com>
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/yg/yggdrasil/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
index 7928a1c6ec87..a999565c94d4 100644
--- a/pkgs/by-name/yg/yggdrasil/package.nix
+++ b/pkgs/by-name/yg/yggdrasil/package.nix
@@ -3,20 +3,27 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "yggdrasil";
-  version = "0.5.14";
+  version = "0.5.15";
 
   src = fetchFromGitHub {
     owner = "yggdrasil-network";
     repo = "yggdrasil-go";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bjyn8p7hu1QYGjfB73g/1pbfaG65u/fBsBXdkq4xqgA=";
+    hash = "sha256-Z8niRksjOC6ZPx6Ot9QG9R3ZLWIJBTIjwGEa2EvBlg8=";
   };
 
-  vendorHash = "sha256-viQ70685CpvxK/lXu/2hQEebcX0Xu7g+tlSNXayArEM=";
+  vendorHash = "sha256-pZjyeDNZFpXhFUs50JzBmo46jQv66YghT6OzuOh6eDg=";
+
+  # These tests require root, but look up the build user before skipping.
+  # Sandboxed Darwin build UIDs may have no account database entry.
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-skip=^(TestCurrentUserid|TestCommonUsername)$"
+  ];
 
   subPackages = [
     "cmd/genkeys"
