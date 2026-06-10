From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] deltachat-desktop: use __structuredAttrs and strictDeps
Date: Wed, 10 Jun 2026 07:56:15 +0000
Message-ID: <530255.patch.df88426fe214@nixpkgs.nixlore.dev>
In-Reply-To: <530255@nixpkgs.nixlore.dev>
References: <530255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530255/commits/df88426fe21422d430b89a9c4824ab5defe28904
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d81ee288f6d31163fd44ec51287ff4c529b2ff45)
---
 pkgs/by-name/de/deltachat-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/deltachat-desktop/package.nix b/pkgs/by-name/de/deltachat-desktop/package.nix
index 7d5f639fb079..80aeb4f63933 100644
--- a/pkgs/by-name/de/deltachat-desktop/package.nix
+++ b/pkgs/by-name/de/deltachat-desktop/package.nix
@@ -39,6 +39,7 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "deltachat-desktop";
   version = "2.51.0";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "deltachat";
@@ -54,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-BSDeOkT75usLmXdAY8QNO+9YxxchrJH2gjFpTzErPXo=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     yq
     makeWrapper
