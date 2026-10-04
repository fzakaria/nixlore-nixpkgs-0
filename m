From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/38] php86Extensions.amqp: mark broken
Date: Sun, 04 Oct 2026 22:07:43 +0000
Message-ID: <570303.patch.7eb55aa889ce@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/7eb55aa889ce05b2f96c53b562f2f57df3a30b2f
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 691da521aa9f8da33ac8f19d83b20d018d8be855)
---
 pkgs/development/php-packages/amqp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
index 8b542ff2ff2a..9d0ea0a3f81f 100644
--- a/pkgs/development/php-packages/amqp/default.nix
+++ b/pkgs/development/php-packages/amqp/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   rabbitmq-c,
   fetchFromGitHub,
 }:
@@ -24,6 +25,7 @@ buildPecl {
   env.AMQP_DIR = rabbitmq-c;
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${version}";
     description = "PHP extension to communicate with any AMQP compliant server";
     license = lib.licenses.php301;
