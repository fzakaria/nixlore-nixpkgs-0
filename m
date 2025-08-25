From: "EndermanbugZJFC" <175898536+Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] animdustry: fix deprecated usage of isLinux
Date: Mon, 25 Aug 2025 15:47:21 +0000
Message-ID: <436806.patch.287485b2ce87@nixpkgs.nixlore.dev>
In-Reply-To: <436806@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806/commits/287485b2ce877cccd38d8a145070c6839e8eab18
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animdustry/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
index b158dce31c17..7e8aec9e68b4 100644
--- a/pkgs/by-name/an/animdustry/package.nix
+++ b/pkgs/by-name/an/animdustry/package.nix
@@ -70,7 +70,7 @@ buildNimPackage (finalAttrs: {
     ''
       runHook preInstall
       mv $out/bin/main $out/bin/animdustry
-      ${lib.optionalString stdenv.isLinux ''
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
         wrapProgram $out/bin/animdustry \
           --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libs}" \
           --set __GLX_VENDOR_LIBRARY_NAME "mesa"
