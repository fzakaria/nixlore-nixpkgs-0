From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchutils: fix version scheme
Date: Tue, 14 Jul 2026 18:09:25 +0000
Message-ID: <541898.patch.a04524c9eac8@nixpkgs.nixlore.dev>
In-Reply-To: <541898@nixpkgs.nixlore.dev>
References: <541898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541898/commits/a04524c9eac8ce7f84256090dc430592b1b11205
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchutils/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/fetchutils/package.nix b/pkgs/by-name/fe/fetchutils/package.nix
index 6cb10e601254..24738406e8fa 100644
--- a/pkgs/by-name/fe/fetchutils/package.nix
+++ b/pkgs/by-name/fe/fetchutils/package.nix
@@ -6,9 +6,9 @@
   scdoc,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fetchutils";
-  version = "unstable-2021-03-16";
+  version = "0.1.0-unstable-2021-03-16";
 
   src = fetchFromGitHub {
     owner = "kiedtl";
@@ -33,9 +33,9 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "Collection of small shell utilities to fetch system information";
-    homepage = "https://github.com/lptstr/fetchutils";
+    homepage = "https://github.com/kiedtl/fetchutils";
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ moni ];
   };
-}
+})
