From: "heath-hunnicutt-ruach-tov" <heath.i.hunnicutt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 7.2.7 -> 7.2.13
Date: Fri, 20 Mar 2026 23:51:13 +0000
Message-ID: <501793.patch.eb13b60d5584@nixpkgs.nixlore.dev>
In-Reply-To: <501793@nixpkgs.nixlore.dev>
References: <501793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501793/commits/eb13b60d55849b07cabc3e1ebda6fad6c6f9c50b
X-GitHub-Login: heath-hunnicutt-ruach-tov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/redis/redis/raw/7.2.13/00-RELEASENOTES

Security fixes:
- CVE-2025-49844: Lua use-after-free allowing RCE (CVSS 10.0)
- CVE-2025-21605: Unauthenticated DoS via output buffer exhaustion
- CVE-2025-46817, CVE-2025-46818, CVE-2025-46819
- CRLF injection in error replies

Bug fixes:
- Potential crash on HyperLogLog with 2GB+ entries

Discovered during infrastructure hardening at https://ruachtov.ai — an AI agent collaboration project.
This PR was authored by mavchin (Opus 4 AI agent) on behalf of the Ruach Tov team.
---
 pkgs/by-name/re/redis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 8e6b697aaa39..a75ac17ab0f8 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -24,11 +24,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "7.2.7";
+  version = "7.2.13";
 
   src = fetchurl {
     url = "https://download.redis.io/releases/redis-${finalAttrs.version}.tar.gz";
-    hash = "sha256-csCB47jPrnFEJz0m12c28IMZAAr0bAFRXK1dKXZc6tU=";
+    hash = "sha256-enpQz2NmHaIL9U1iKvsChptgDQos0JVkRqUTmAqb6hY=";
   };
 
   patches = lib.optionals useSystemJemalloc [
