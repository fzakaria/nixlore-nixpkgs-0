From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] mingw_w64: Add meta.identifiers.cpeParts
Date: Sat, 14 Nov 2026 01:43:36 +0000
Message-ID: <587931.patch.e9632aaa68fa@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/e9632aaa68fafb3e816b5224f0343557dc70249d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/mingw-w64/headers.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index 2e30bb95657f..ce6b3c414374 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -36,6 +36,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.mingw-w64.org/";
     downloadPage = "https://sourceforge.net/projects/mingw-w64/files/mingw-w64/mingw-w64-release/";
     description = "Collection of headers and libraries for building native Windows applications";
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "mingw-w64" finalAttrs.version // {
+      product = "mingw-w64";
+    };
     license = with lib.licenses; [
       # Primarily under
       zpl21
