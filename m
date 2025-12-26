From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] debugedit: limit to elf platforms
Date: Fri, 26 Dec 2025 04:56:51 +0000
Message-ID: <474245.patch.528d35f4b450@nixpkgs.nixlore.dev>
In-Reply-To: <474245@nixpkgs.nixlore.dev>
References: <474245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474245/commits/528d35f4b4502417fa8d1bd8a138f9f4187ce064
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/debugedit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/debugedit/package.nix b/pkgs/by-name/de/debugedit/package.nix
index 7417a7e7790d..002c5a75dd1a 100644
--- a/pkgs/by-name/de/debugedit/package.nix
+++ b/pkgs/by-name/de/debugedit/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     description = "Provides programs and scripts for creating debuginfo and source file distributions, collect build-ids and rewrite source paths in DWARF data for debugging, tracing and profiling";
     homepage = "https://sourceware.org/debugedit/";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
+    platforms = [ lib.systems.inspect.patterns.isElf ];
     maintainers = with lib.maintainers; [ deliciouslytyped ];
   };
 }
