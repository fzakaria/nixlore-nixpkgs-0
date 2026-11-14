From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mingw_w64: Add meta.identifiers.cpeParts
Date: Sat, 14 Nov 2026 03:03:39 +0000
Message-ID: <587942.patch.3a00e3b513b9@nixpkgs.nixlore.dev>
In-Reply-To: <587942@nixpkgs.nixlore.dev>
References: <587942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587942/commits/3a00e3b513b9067e7540952a4b173015367aaf3c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e9632aaa68fafb3e816b5224f0343557dc70249d)
---
 pkgs/os-specific/windows/mingw-w64/headers.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index a60455b38700..68602f403ca1 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -33,6 +33,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.mingw-w64.org/";
     downloadPage = "https://sourceforge.net/projects/mingw-w64/files/mingw-w64/mingw-w64-release/";
     description = "Collection of headers and libraries for building native Windows applications";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "mingw-w64" finalAttrs.version // {
+      product = "mingw-w64";
+    };
     license = with lib.licenses; [
       # Primarily under
       zpl21
