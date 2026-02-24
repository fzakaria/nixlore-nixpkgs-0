From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib: fix cygwin build
Date: Tue, 24 Feb 2026 02:35:38 +0000
Message-ID: <493530.patch.65346a4e7967@nixpkgs.nixlore.dev>
In-Reply-To: <493530@nixpkgs.nixlore.dev>
References: <493530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493530/commits/65346a4e796797e09db78dc1f76cb026a9aabc3f
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cygwin currently uses the same makefile as Windows, so it needs the same
workaround.
---
 pkgs/development/libraries/zlib/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index d7f8229e17a9..72b0fcc207f7 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -6,7 +6,8 @@
   static ? true,
   # If true, a separate .static output is created and the .a is moved there.
   # If false, and if `{ static = true; }`, the .a stays in the main output.
-  splitStaticOutput ? shared && static && !stdenv.hostPlatform.isWindows,
+  splitStaticOutput ?
+    shared && static && !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin),
   testers,
   minizip,
 }:
