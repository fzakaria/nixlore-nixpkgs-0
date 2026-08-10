From: "thomasjm" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ark: set R_LIBS_SITE to fix detection of installed packges
Date: Mon, 10 Aug 2026 23:27:53 +0000
Message-ID: <551302.patch.dfccd873126a@nixpkgs.nixlore.dev>
In-Reply-To: <551302@nixpkgs.nixlore.dev>
References: <551302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551302/commits/dfccd873126a28e35e271da691232c64da290cff
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/ark/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ar/ark/package.nix b/pkgs/by-name/ar/ark/package.nix
index fbdbed890c23..015bf5ffaf52 100644
--- a/pkgs/by-name/ar/ark/package.nix
+++ b/pkgs/by-name/ar/ark/package.nix
@@ -38,10 +38,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doCheck = false;
 
   # Ark loads R dynamically at runtime, locating it via `R_HOME` or by running
-  # `R RHOME`. Put R on PATH so the kernel works out of the box.
+  # `R RHOME`. Put R on PATH so the kernel works out of the box. Also set
+  # R_LIBS_SITE so that ark can find installed packages.
   postInstall = ''
     wrapProgram $out/bin/ark \
-      --suffix PATH : ${lib.makeBinPath [ R ]}
+      --suffix PATH : ${lib.makeBinPath [ R ]} \
+      --prefix R_LIBS_SITE : "$(${lib.getExe' R "Rscript"} -e 'cat(Sys.getenv("R_LIBS_SITE"))')"
   '';
 
   meta = {
