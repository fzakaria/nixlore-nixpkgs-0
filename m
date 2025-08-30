From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/hooks/zig.section.md: Use pkgsBuildHost.zig.hooks
Date: Sat, 30 Aug 2025 13:27:05 +0000
Message-ID: <438621.patch.312037275115@nixpkgs.nixlore.dev>
In-Reply-To: <438621@nixpkgs.nixlore.dev>
References: <438621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438621/commits/3120372751151e5b25193890b00f0d7be741bdcb
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #211340 for reason
---
 doc/hooks/zig.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/hooks/zig.section.md b/doc/hooks/zig.section.md
index 58515087c59a..e1c4beeb0464 100644
--- a/doc/hooks/zig.section.md
+++ b/doc/hooks/zig.section.md
@@ -10,13 +10,13 @@ In Nixpkgs, `zig.hook` overrides the default build, check and install phases.
 {
   lib,
   stdenv,
-  zig,
+  pkgsBuildHost,
 }:
 
 stdenv.mkDerivation {
   # . . .
 
-  nativeBuildInputs = [ zig.hook ];
+  nativeBuildInputs = [ pkgsBuildHost.zig.hook ];
 
   zigBuildFlags = [ "-Dman-pages=true" ];
 
