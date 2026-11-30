From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colm: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 15:47:18 +0000
Message-ID: <595626.patch.cf6dd1ab3f15@nixpkgs.nixlore.dev>
In-Reply-To: <595626@nixpkgs.nixlore.dev>
References: <595626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595626/commits/cf6dd1ab3f15b72effb6ddafdf51b6debf60c5ab
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/co/colm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colm/package.nix b/pkgs/by-name/co/colm/package.nix
index a24f35ca196a..d9debbe17c0c 100644
--- a/pkgs/by-name/co/colm/package.nix
+++ b/pkgs/by-name/co/colm/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.colm.net/files/colm/colm-${finalAttrs.version}.tar.gz";
-    sha256 = "0f76iri173l2wja2v7qrwmf958cqwh5g9x4bhj2z8wknmlla6gz4";
+    hash = "sha256-5D+jKK12cvSFhIv09ArkmKGSXOUZny2U5IKOE2KO5jg=";
   };
 
   patches = [ ./cross-compile.patch ];
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   postInstall = ''
     wrapProgram $out/bin/colm \
       --prefix PATH ":" ${gcc}/bin
