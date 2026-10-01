From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] knot-resolver-manager_6: buildPythonPackage -> *Application
Date: Thu, 01 Oct 2026 17:24:05 +0000
Message-ID: <569096.patch.188c4a34f327@nixpkgs.nixlore.dev>
In-Reply-To: <569096@nixpkgs.nixlore.dev>
References: <569096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569096/commits/188c4a34f327a2767db65260fbb34a82694ad635
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need for anyone else to touch these Python modules.
We also get a nicer derivation name this way,
though maybe it's a bit too similar to the Python-less part.
---
 pkgs/by-name/kn/knot-resolver-manager_6/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
index 1758f50817b0..2ed298ca8c86 100644
--- a/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver-manager_6/package.nix
@@ -8,7 +8,7 @@ let
   kresd = knot-resolver_6.finalPackage; # TODO: does the finalPackage help us?
 in
 assert lib.versionAtLeast kresd.version "6.0.0";
-python3Packages.buildPythonPackage {
+python3Packages.buildPythonApplication {
   pname = "knot-resolver";
   inherit (kresd) version src;
   pyproject = true;
