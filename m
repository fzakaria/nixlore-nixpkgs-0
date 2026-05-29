From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyslog: flatten nested attribute set in passthru tests
Date: Fri, 29 May 2026 10:06:23 +0000
Message-ID: <525516.patch.7793abac87b8@nixpkgs.nixlore.dev>
In-Reply-To: <525516@nixpkgs.nixlore.dev>
References: <525516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525516/commits/7793abac87b8a3237d5234c1f5980406143e04c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes build rsyslog.tests work.
---
 pkgs/by-name/rs/rsyslog/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsyslog/package.nix b/pkgs/by-name/rs/rsyslog/package.nix
index 7019ed63e8e2..e9f4f2d36c15 100644
--- a/pkgs/by-name/rs/rsyslog/package.nix
+++ b/pkgs/by-name/rs/rsyslog/package.nix
@@ -182,9 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_LINK = "-lz";
 
-  passthru.tests = {
-    nixos-rsyslogd = nixosTests.rsyslogd;
-  };
+  passthru.tests = nixosTests.rsyslogd;
 
   meta = {
     homepage = "https://www.rsyslog.com/";
