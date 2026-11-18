From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] praat: 7.0.1 -> 7.0.3
Date: Wed, 18 Nov 2026 21:29:31 +0000
Message-ID: <590081.patch.1792460cf0fa@nixpkgs.nixlore.dev>
In-Reply-To: <590081@nixpkgs.nixlore.dev>
References: <590081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590081/commits/1792460cf0fa1ac8ee140bc699e3962cab090e82
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/praat/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/pr/praat/package.nix b/pkgs/by-name/pr/praat/package.nix
index 9b4c55adc38a..b2349055bcae 100644
--- a/pkgs/by-name/pr/praat/package.nix
+++ b/pkgs/by-name/pr/praat/package.nix
@@ -8,29 +8,19 @@
   stdenv,
   wrapGAppsHook3,
   libjack2,
-  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "praat";
-  version = "7.0.01";
+  version = "7.0.03";
 
   src = fetchFromGitHub {
     owner = "praat";
     repo = "praat.github.io";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LDE3xmZVjO/AuInLpH853tMit39MRKjtrtWLBNNm7qQ=";
+    hash = "sha256-53kFJxpAWuVB071ERK2FtcDUuwvlggHycIAXOR2zcBA=";
   };
 
-  # quick fix for now, better fix coming soon
-  patches = [
-    (fetchpatch2 {
-      name = "CVE-2026-110698.patch";
-      url = "https://github.com/praat/praat.github.io/commit/a910d21a2705ef4cd16d91f29cdc8da1ab1a7221.patch?full_index=1";
-      hash = "sha256-JWpjTq2nJnlutD6pmb0OD38CslkUB7Wxm6NcJyZWwXE=";
-    })
-  ];
-
   strictDeps = true;
 
   nativeBuildInputs = [
