From: "Lily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchzip: change recursive permissions from +w to +rwX
Date: Sat, 22 Aug 2026 23:29:26 +0000
Message-ID: <555543.patch.9df3db0331a1@nixpkgs.nixlore.dev>
In-Reply-To: <555543@nixpkgs.nixlore.dev>
References: <555543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555543/commits/9df3db0331a1c9e0ab13d1e3f544e76104797d50
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #555542
---
 pkgs/build-support/fetchzip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4878ece47f76..ae76e9a35785 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -83,7 +83,7 @@ lib.extendMkDerivation {
         renamed="$TMPDIR/${tmpFilename}"
         mv "$downloadedFile" "$renamed"
         unpackFile "$renamed"
-        chmod -R +w "$unpackDir"
+        chmod -R +rwX "$unpackDir"
       ''
       + (
         if finalAttrs.stripRoot then
