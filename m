From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.batinfo: 2.0 -> 0.4.2
Date: Sat, 28 Feb 2026 23:48:51 +0000
Message-ID: <495358.patch.43a948d3daf2@nixpkgs.nixlore.dev>
In-Reply-To: <495358@nixpkgs.nixlore.dev>
References: <495358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495358/commits/43a948d3daf23f85feaa63619a91dd62ef757124
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/batinfo/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/batinfo/default.nix b/pkgs/development/python-modules/batinfo/default.nix
index 16b277994a9b..1c607683ba72 100644
--- a/pkgs/development/python-modules/batinfo/default.nix
+++ b/pkgs/development/python-modules/batinfo/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "batinfo";
-  version = "2.0";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "batinfo";
     tag = "v${version}";
-    hash = "sha256-7oR8FRnl6reFHKPf49ZH3zQIjgOX1KTOxb3aCRNYOSg=";
+    hash = "sha256-GgAJJA8bzQJLAU+nxmkDa5LFTHc4NGi+nj9PfKyw8/M=";
   };
 
   postPatch = ''
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     "test_batinfo_name_default"
   ];
 
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Module to retrieve battery information";
     homepage = "https://github.com/nicolargo/batinfo";
