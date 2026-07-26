From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pqiv: modernize
Date: Sun, 26 Jul 2026 21:55:34 +0000
Message-ID: <546088.patch.ceebc551a292@nixpkgs.nixlore.dev>
In-Reply-To: <546088@nixpkgs.nixlore.dev>
References: <546088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546088/commits/ceebc551a2927990b17af7c318baf363e141833c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pq/pqiv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pq/pqiv/package.nix b/pkgs/by-name/pq/pqiv/package.nix
index e97de1663bb4..e1063c1af0be 100644
--- a/pkgs/by-name/pq/pqiv/package.nix
+++ b/pkgs/by-name/pq/pqiv/package.nix
@@ -10,12 +10,16 @@
   libspectre,
   libwebp,
   poppler,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pqiv";
   version = "2.13.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "phillipberndt";
     repo = "pqiv";
@@ -37,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   prePatch = "patchShebangs .";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Powerful image viewer with minimal UI";
     homepage = "https://www.pberndt.com/Programme/Linux/pqiv";
