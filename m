From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/38] php86Extensions.rdkafka: mark broken
Date: Sun, 04 Oct 2026 22:07:49 +0000
Message-ID: <570303.patch.59603943f625@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/59603943f625bc69b0cb5ea1d5d0b70d9284b5a0
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c1162ace41830e54f8f4008859dafe5e832033e)
---
 pkgs/development/php-packages/rdkafka/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/rdkafka/default.nix b/pkgs/development/php-packages/rdkafka/default.nix
index 0d9a400d0428..cfb171a69480 100644
--- a/pkgs/development/php-packages/rdkafka/default.nix
+++ b/pkgs/development/php-packages/rdkafka/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   rdkafka,
   pcre2,
 }:
@@ -21,6 +22,7 @@ buildPecl {
   '';
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "Kafka client based on librdkafka";
     license = lib.licenses.mit;
     homepage = "https://github.com/arnaud-lb/php-rdkafka";
