From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Wrap the patch in a condition
Date: Mon, 01 Sep 2025 10:56:37 +0000
Message-ID: <439142.patch.b5b82569a367@nixpkgs.nixlore.dev>
In-Reply-To: <439142@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142/commits/b5b82569a367b8b41b78f2ca2ae250d158399a1e
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index ab1549ad53a0..ed4d9a05abb7 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -91,10 +91,10 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
   dontCargoSetupPostUnpack = true;
   patches = [
     # Should not be necessary after 25.9
-    (fetchpatch {
+    (lib.optionalString (lib.versions.majorMinor version == "25.8") (fetchpatch {
       url = "https://github.com/ClickHouse/ClickHouse/commit/67a42b78cdf1c793e78c1adbcc34162f67044032.patch";
       sha256 = "7VF+JSztqTWD+aunCS3UVNxlRdwHc2W5fNqzDyeo3Fc=";
-    })
+    }))
   ];
 
   postPatch = ''
