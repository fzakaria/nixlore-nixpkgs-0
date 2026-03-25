From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: re-introduce `nodejs.src`
Date: Wed, 25 Mar 2026 10:31:22 +0000
Message-ID: <503319.patch.9ac93f6adebd@nixpkgs.nixlore.dev>
In-Reply-To: <503319@nixpkgs.nixlore.dev>
References: <503319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503319/commits/9ac93f6adebd361ab6cc5e1948dccb8e65e1d786
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was always equivalent to nodejs-slim.src.

This is a follow-up on #481461 which has links from a number of downstream projects that hit this.

This is a slightly neater change compared to #501357,
but is a mass rebuild so will have to go via staging.
We can either merge #501357 first for a 'quick fix' and
then this change, or forgo a quick fix and just have
this one.
---
 pkgs/development/web/nodejs/symlink.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
index 87bbdbec6314..ed9945cd1d76 100644
--- a/pkgs/development/web/nodejs/symlink.nix
+++ b/pkgs/development/web/nodejs/symlink.nix
@@ -5,7 +5,12 @@
 }:
 symlinkJoin {
   pname = "nodejs";
-  inherit (nodejs-slim) version passthru meta;
+  inherit (nodejs-slim)
+    version
+    src
+    passthru
+    meta
+    ;
   paths = [
     nodejs-slim
     nodejs-slim.npm
