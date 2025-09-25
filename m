From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clickhouse: Drop -lts from pname
Date: Thu, 25 Sep 2025 16:45:14 +0000
Message-ID: <446089.patch.d68358456e23@nixpkgs.nixlore.dev>
In-Reply-To: <446089@nixpkgs.nixlore.dev>
References: <446089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446089/commits/d68358456e23d8ca26d43d6d0a3b0886cbc07ce3
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index fffeaa3145c0..53ad8758f507 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -32,7 +32,7 @@ let
   llvmStdenv = llvmPackages_19.stdenv;
 in
 llvmStdenv.mkDerivation (finalAttrs: {
-  pname = "clickhouse" + lib.optionalString lts "-lts";
+  pname = "clickhouse";
   inherit version;
 
   src = fetchFromGitHub rec {
