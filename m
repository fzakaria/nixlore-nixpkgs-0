From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mariadb-connector-c_{3_1,3_2,3_3}: conditionalize GCC 15 patch
Date: Tue, 09 Sep 2025 20:09:09 +0000
Message-ID: <441576.patch.9a988edb4a09@nixpkgs.nixlore.dev>
In-Reply-To: <441576@nixpkgs.nixlore.dev>
References: <441576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441576/commits/9a988edb4a096b0e9075396b2c6d9747b572300e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won’t be needed for 3.4 when that version is added, but will
stay around for older versions.
---
 pkgs/servers/sql/mariadb/connector-c/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
index f3ae54e43a5a..628bf08c79aa 100644
--- a/pkgs/servers/sql/mariadb/connector-c/default.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     inherit hash;
   };
 
-  patches = [
+  patches = lib.optionals (lib.versionOlder version "3.4") [
     # fix compilation against gcc15
     (fetchpatch {
       url = "https://github.com/mariadb-corporation/mariadb-connector-c/commit/e8448137f3365568090d5c0d4051039ddc1cdb6f.patch";
