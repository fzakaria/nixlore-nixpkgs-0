From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zita-resampler: use sourceRoot
Date: Tue, 09 Dec 2025 02:32:32 +0000
Message-ID: <469153.patch.36df94031f14@nixpkgs.nixlore.dev>
In-Reply-To: <469153@nixpkgs.nixlore.dev>
References: <469153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469153/commits/36df94031f14e0796990f01acb23b166c6fd9f81
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zita-resampler/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zi/zita-resampler/package.nix b/pkgs/by-name/zi/zita-resampler/package.nix
index 52fd8060514d..4c4a4c41763e 100644
--- a/pkgs/by-name/zi/zita-resampler/package.nix
+++ b/pkgs/by-name/zi/zita-resampler/package.nix
@@ -13,15 +13,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0lgpTOxf8y32GgYtcVbLDUDzyKvbsSZx3LKaDcdID6A=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/source";
+
   makeFlags = [
     "PREFIX=$(out)"
     "SUFFIX="
   ];
 
-  postPatch = ''
-    cd source
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
     substituteInPlace Makefile \
       --replace-fail '-DENABLE_SSE2' ""
   '';
