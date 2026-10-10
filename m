From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] apacheHttpdPackages.mod_perl: migrate to finalAttrs
Date: Sat, 10 Oct 2026 21:50:50 +0000
Message-ID: <572610.patch.e8ad43908547@nixpkgs.nixlore.dev>
In-Reply-To: <572610@nixpkgs.nixlore.dev>
References: <572610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572610/commits/e8ad43908547da9e9ef8be6a25c1daef925ac283
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-4-8
---
 pkgs/servers/http/apache-modules/mod_perl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_perl/default.nix b/pkgs/servers/http/apache-modules/mod_perl/default.nix
index 4c08d2aaf22d..b6dd43ce4fe3 100644
--- a/pkgs/servers/http/apache-modules/mod_perl/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_perl/default.nix
@@ -8,12 +8,12 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mod_perl";
   version = "2.0.13";
 
   src = fetchurl {
-    url = "mirror://apache/perl/${pname}-${version}.tar.gz";
+    url = "mirror://apache/perl/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-reO+McRHuESIaf7N/KziWNbVh7jGx3PF8ic19w2C1to=";
   };
 
@@ -55,4 +55,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
-}
+})
