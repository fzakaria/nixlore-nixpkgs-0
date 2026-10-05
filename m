From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighttpd: use Lua 5.5 for mod_magnet
Date: Mon, 05 Oct 2026 14:16:04 +0000
Message-ID: <570531.patch.0fc74314bcae@nixpkgs.nixlore.dev>
In-Reply-To: <570531@nixpkgs.nixlore.dev>
References: <570531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570531/commits/0fc74314bcae16c9ef51eeaad4ee500d03964562
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream supports Lua 5.5 in its build system and uses it in CI. Select
Lua 5.5 instead of 5.1 when enableMagnet is enabled. The feature remains
disabled by default, so ordinary lighttpd builds are unchanged.

Existing administrator-provided magnet scripts may need changes for the
Lua 5.1 to 5.5 language and library differences.

https://github.com/lighttpd/lighttpd1.4/blob/lighttpd-1.4.85/NEWS#L91
https://github.com/lighttpd/lighttpd1.4/blob/lighttpd-1.4.85/configure.ac#L1413

Assisted-by: Codex (GPT-6.1-sol)
---
 pkgs/by-name/li/lighttpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lighttpd/package.nix b/pkgs/by-name/li/lighttpd/package.nix
index 4ff292424943..404604dc013c 100644
--- a/pkgs/by-name/li/lighttpd/package.nix
+++ b/pkgs/by-name/li/lighttpd/package.nix
@@ -15,7 +15,7 @@
   enableDbi ? false,
   libdbi,
   enableMagnet ? false,
-  lua5_1,
+  lua5_5,
   enableMysql ? false,
   libmysqlclient,
   enableLdap ? false,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optional enableDbi libdbi
-  ++ lib.optional enableMagnet lua5_1
+  ++ lib.optional enableMagnet lua5_5
   ++ lib.optional enableMysql libmysqlclient
   ++ lib.optional enableLdap openldap
   ++ lib.optional enablePam linux-pam
