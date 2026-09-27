From: =?utf-8?q?Andr=C3=A9_Kugland?= <kugland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pd-else: mark broken with puredata 0.56
Date: Sun, 27 Sep 2026 15:38:41 +0000
Message-ID: <567538.patch.768dcbf35461@nixpkgs.nixlore.dev>
In-Reply-To: <567538@nixpkgs.nixlore.dev>
References: <567538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567538/commits/768dcbf35461efbf6865c66446bf7f970fe968f8
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pd-else 1.0-rc13 fails to build against puredata >= 0.56: pdlua.c
calls glist_findrtext, which puredata renamed to glist_getrtext.
Fixed upstream in pd-else 1.0-rc14 (see follow-up PR).

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/pd/pd-else/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pd-else/package.nix b/pkgs/by-name/pd/pd-else/package.nix
index adcd63d80c74..ac92a1e32e74 100644
--- a/pkgs/by-name/pd/pd-else/package.nix
+++ b/pkgs/by-name/pd/pd-else/package.nix
@@ -76,7 +76,9 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/porres/pd-else";
     license = lib.licenses.wtfpl;
     platforms = lib.platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
+    # pd-else 1.0-rc13 doesn't build against puredata >= 0.56: pdlua.c calls
+    # glist_findrtext, which was renamed to glist_getrtext. Fixed in 1.0-rc14.
+    broken = true;
     maintainers = [ lib.maintainers.kugland ];
   };
 }
