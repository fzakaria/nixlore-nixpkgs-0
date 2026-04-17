From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: build with fts_flatcurve
Date: Fri, 17 Apr 2026 14:12:31 +0000
Message-ID: <510917.patch.5761a0b819e1@nixpkgs.nixlore.dev>
In-Reply-To: <510917@nixpkgs.nixlore.dev>
References: <510917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510917/commits/5761a0b819e1970c73486be3191ceaafb84d26f0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a plugin, but is now a built-in since 2.4.0.
---
 pkgs/by-name/do/dovecot/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index fbdfcef9557a..69d843c21e57 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -29,6 +29,7 @@
   libxcrypt,
   libstemmer,
   cyrus_sasl,
+  xapian,
   nixosTests,
   fetchpatch,
   rpcsvc-proto,
@@ -80,6 +81,10 @@ stdenv.mkDerivation (finalAttrs: {
     libstemmer
     cyrus_sasl.dev
   ]
+  ++ lib.optionals (lib.versionAtLeast version "2.4") [
+    # fts_flatcurve built-in
+    xapian
+  ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux) [
     systemd
     pam
