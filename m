From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzdata: use checkFlags instead of checkFlagsArray
Date: Sun, 08 Nov 2026 13:46:09 +0000
Message-ID: <584950.patch.3ead03c292d0@nixpkgs.nixlore.dev>
In-Reply-To: <584950@nixpkgs.nixlore.dev>
References: <584950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584950/commits/3ead03c292d0e4baf176a86932e479c57d4ab546
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the ...FlagsArray is no longer necessary with structured attributes
as ...Flags are now actual arrays on the bash side.
---
 pkgs/by-name/tz/tzdata/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 14898da9f829..1a8b291597c4 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     # See: https://lists.iana.org/hyperkitty/list/tz@iana.org/message/WCIAEEDCPA5HT3LLJK6YQ6FH7ND5ORIK/
     release_timestamp=$(awk '/^Release /{print $4, $5, $6; exit}' NEWS)
     release_time_t=$(date -d"$release_timestamp" +%s)
-    checkFlagsArray+=(
+    checkFlags+=(
       "CHECK_NOW_TIMESTAMP=$release_time_t"
     )
   '';
