From: "pilz0" <marie0@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmacct: add optional apache-kafka dependency
Date: Wed, 01 Oct 2025 07:54:32 +0000
Message-ID: <447668.patch.8d141eccad44@nixpkgs.nixlore.dev>
In-Reply-To: <447668@nixpkgs.nixlore.dev>
References: <447668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447668/commits/8d141eccad4427d374e0a9514bd0b56c1a3fd676
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmacct/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pm/pmacct/package.nix b/pkgs/by-name/pm/pmacct/package.nix
index b7124af8a101..97f9a078c631 100644
--- a/pkgs/by-name/pm/pmacct/package.nix
+++ b/pkgs/by-name/pm/pmacct/package.nix
@@ -8,6 +8,8 @@
   libpcap,
   libcdada,
   # Optional Dependencies
+  withKafka ? true,
+  rdkafka,
   withJansson ? true,
   jansson,
   withNflog ? true,
@@ -45,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcdada
     libpcap
   ]
+  ++ lib.optional withKafka rdkafka
   ++ lib.optional withJansson jansson
   ++ lib.optional withNflog libnetfilter_log
   ++ lib.optional withSQLite sqlite
@@ -61,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   configureFlags = [
     "--with-pcap-includes=${libpcap}/include"
   ]
+  ++ lib.optional withKafka "--enable-kafka"
   ++ lib.optional withJansson "--enable-jansson"
   ++ lib.optional withNflog "--enable-nflog"
   ++ lib.optional withSQLite "--enable-sqlite3"
