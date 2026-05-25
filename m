From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multitran.libmtquery: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 13:04:51 +0000
Message-ID: <524009.patch.2cf1a63a3784@nixpkgs.nixlore.dev>
In-Reply-To: <524009@nixpkgs.nixlore.dev>
References: <524009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524009/commits/2cf1a63a3784d24427355a0393f85dc853563590
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/multitran/libmtquery/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/multitran/libmtquery/default.nix b/pkgs/tools/text/multitran/libmtquery/default.nix
index ce4ede6cd78f..2e27056f68b3 100644
--- a/pkgs/tools/text/multitran/libmtquery/default.nix
+++ b/pkgs/tools/text/multitran/libmtquery/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     multitrandata
   ];
 
-  NIX_LDFLAGS = "-lbtree";
+  env.NIX_LDFLAGS = "-lbtree";
 
   patchPhase = ''
     sed -i -e 's@\$(DESTDIR)/usr@'$out'@' \
