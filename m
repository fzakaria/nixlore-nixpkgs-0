From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] orthanc-framework: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 21:59:28 +0000
Message-ID: <486055.patch.de4ffad73023@nixpkgs.nixlore.dev>
In-Reply-To: <486055@nixpkgs.nixlore.dev>
References: <486055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486055/commits/de4ffad73023628ab62948061dee423990c03876
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orthanc-framework/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orthanc-framework/package.nix b/pkgs/by-name/or/orthanc-framework/package.nix
index cb995af664eb..4851f4857cc4 100644
--- a/pkgs/by-name/or/orthanc-framework/package.nix
+++ b/pkgs/by-name/or/orthanc-framework/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     icu
   ];
 
-  NIX_LDFLAGS = lib.strings.concatStringsSep " " [
+  env.NIX_LDFLAGS = toString [
     "-L${lib.getLib zlib}"
     "-lz"
     "-L${lib.getLib gtest}"
