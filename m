From: "Ralph Seichter" <github@seichter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pwgen: Add CFLAGS config
Date: Sat, 25 Apr 2026 02:53:33 +0000
Message-ID: <513252.patch.1764fe9086b8@nixpkgs.nixlore.dev>
In-Reply-To: <513252@nixpkgs.nixlore.dev>
References: <513252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513252/commits/1764fe9086b8bd7d55744ace81536e5e4949d79e
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Address #511329 (Darwin regressions from autoconf update)
---
 pkgs/by-name/pw/pwgen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pw/pwgen/package.nix b/pkgs/by-name/pw/pwgen/package.nix
index ae8d6c42187c..3477eaf3f229 100644
--- a/pkgs/by-name/pw/pwgen/package.nix
+++ b/pkgs/by-name/pw/pwgen/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
     autoreconfHook
   ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   meta = {
     description = "Password generator which creates passwords which can be easily memorized by a human";
     homepage = "https://github.com/tytso/pwgen";
