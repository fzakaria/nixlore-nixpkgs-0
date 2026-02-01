From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] min: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:19 +0000
Message-ID: <486055.patch.24ec62e7cc48@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/24ec62e7cc48002968d4e770d4a976ee695923ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/min/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/min/package.nix b/pkgs/by-name/mi/min/package.nix
index b9c1e02be666..b5761848813a 100644
--- a/pkgs/by-name/mi/min/package.nix
+++ b/pkgs/by-name/mi/min/package.nix
@@ -31,7 +31,7 @@ buildNimPackage (finalAttrs: {
       -exec sed 's|{\.passL:.*\.}|discard|g' -i {} \;
   '';
 
-  NIX_LDFLAGS = [ "-lpcre" ];
+  env.NIX_LDFLAGS = toString [ "-lpcre" ];
 
   meta = {
     description = "Functional, concatenative programming language with a minimalist syntax";
