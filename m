From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/49] mmh: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Fri, 30 Jan 2026 22:11:22 +0000
Message-ID: <485484.patch.4b3063a738ac@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484/commits/4b3063a738ac10309ba83dce9a811fc699711fc3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mmh/package.nix b/pkgs/by-name/mm/mmh/package.nix
index 2dbcea7045ce..1618352e38ab 100644
--- a/pkgs/by-name/mm/mmh/package.nix
+++ b/pkgs/by-name/mm/mmh/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
 
   # mhl.c:1031:58: error: pointer type mismatch in conditional expression []
   #  1031 |                 putstr((c1->c_flags & RTRIM) ? rtrim(cp) : cp);
-  NIX_CFLAGS_COMPILE = [ " -Wno-error=incompatible-pointer-types" ];
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=incompatible-pointer-types" ];
 
   enableParallelBuilding = true;
 
