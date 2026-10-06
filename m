From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.protobuf: mark broken
Date: Tue, 06 Oct 2026 19:49:43 +0000
Message-ID: <571002.patch.b2a21f465254@nixpkgs.nixlore.dev>
In-Reply-To: <571002@nixpkgs.nixlore.dev>
References: <571002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571002/commits/b2a21f46525493f02abc4de7ab65e56f5cff5dde
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/protobuf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/protobuf/default.nix b/pkgs/development/php-packages/protobuf/default.nix
index 0367dd4fc533..0f01a754e237 100644
--- a/pkgs/development/php-packages/protobuf/default.nix
+++ b/pkgs/development/php-packages/protobuf/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   pcre2,
 }:
 
@@ -13,6 +14,7 @@ buildPecl {
   buildInputs = [ pcre2 ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "Google's language-neutral, platform-neutral, extensible mechanism for serializing structured data";
     license = lib.licenses.bsd3;
     homepage = "https://developers.google.com/protocol-buffers/";
