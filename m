From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] tcl.mkTclDerivation: enable structuredAttrs, clean up epxect package
Date: Mon, 10 Aug 2026 13:22:46 +0000
Message-ID: <551143.patch.11714136321d@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/11714136321dbdc76400145319a825ec29c08c44
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix    | 2 ++
 pkgs/development/tcl-modules/by-name/ex/expect/package.nix | 2 --
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index d3621d4b5899..27dcc11502fd 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -76,6 +76,8 @@ lib.extendMkDerivation {
         }
         // args.env or { };
 
+        __structuredAttrs = true;
+
         meta = {
           platforms = tcl.meta.platforms;
         }
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
index bf488e68f8ac..14526ebc3c1d 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -38,8 +38,6 @@ tcl.mkTclDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  __structuredAttrs = true;
-
   postInstall = ''
     tclWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tcl ]})
     ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${finalAttrs.version})"}
