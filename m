From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/51] pgbadger: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:11 +0000
Message-ID: <488870.patch.f678c90122be@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/f678c90122be58d48e7d6057e1531a3d7e353b73
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pgbadger/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/pgbadger/default.nix b/pkgs/tools/misc/pgbadger/default.nix
index d7eca4105d66..a40067490fa8 100644
--- a/pkgs/tools/misc/pgbadger/default.nix
+++ b/pkgs/tools/misc/pgbadger/default.nix
@@ -29,7 +29,7 @@ buildPerlPackage rec {
 
   outputs = [ "out" ];
 
-  PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
+  env.PERL_MM_OPT = "INSTALL_BASE=${placeholder "out"}";
 
   buildInputs = [
     JSONXS
