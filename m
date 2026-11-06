From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ncompress: enable structuredAttrs, use tag/hash
Date: Fri, 06 Nov 2026 16:27:00 +0000
Message-ID: <584080.patch.c7b5e970271d@nixpkgs.nixlore.dev>
In-Reply-To: <584080@nixpkgs.nixlore.dev>
References: <584080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584080/commits/c7b5e970271d2219607d0449324794d2a50c47e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nc/ncompress/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nc/ncompress/package.nix b/pkgs/by-name/nc/ncompress/package.nix
index 4e60bbee8921..df7fa289ff7c 100644
--- a/pkgs/by-name/nc/ncompress/package.nix
+++ b/pkgs/by-name/nc/ncompress/package.nix
@@ -12,8 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "vapier";
     repo = "ncompress";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Yhs3C5/kR7Ve56E84usYJprxIMAIwXVahLi1N9TIfj0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Yhs3C5/kR7Ve56E84usYJprxIMAIwXVahLi1N9TIfj0=";
   };
 
   patches = [
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     mv $out/bin/uncompress $out/bin/uncompress-ncompress
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://vapier.github.io/ncompress/";
     license = lib.licenses.publicDomain;
