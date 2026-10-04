From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/38] php86Extensions.yaml: mark broken
Date: Sun, 04 Oct 2026 22:08:11 +0000
Message-ID: <570303.patch.f6e6432dd2c8@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/f6e6432dd2c846c96d949632b694695963a67ebb
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc3a36d7c70aed1f9b062767113f0609f2225ff4)
---
 pkgs/development/php-packages/yaml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/yaml/default.nix b/pkgs/development/php-packages/yaml/default.nix
index 1982ffd8d8c2..9cf8d2bb97c5 100644
--- a/pkgs/development/php-packages/yaml/default.nix
+++ b/pkgs/development/php-packages/yaml/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   libyaml,
 }:
 
@@ -17,6 +18,7 @@ buildPecl {
   ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "YAML-1.1 parser and emitter";
     license = lib.licenses.mit;
     homepage = "https://github.com/php/pecl-file_formats-yaml";
