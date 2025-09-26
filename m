From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] procps: fix runHook
Date: Fri, 26 Sep 2025 03:10:09 +0000
Message-ID: <446219.patch.fbc832e54ae2@nixpkgs.nixlore.dev>
In-Reply-To: <446219@nixpkgs.nixlore.dev>
References: <446219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446219/commits/fbc832e54ae2096f466bef4212bb0d8df38eacff
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/commit/ec8cebbdc94fddab2c7d0a7a5368d14f87aec77f
---
 pkgs/os-specific/linux/procps-ng/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index 027806f45225..33030883efda 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -54,12 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = lib.optionalString watchOnly ''
-    runHooks preInstall
+    runHook preInstall
 
     install -m 0755 -D src/watch $out/bin/watch
     install -m 0644 -D man/watch.1 $out/share/man/man1/watch.1
 
-    runHooks postInstall
+    runHook postInstall
   '';
 
   # no obvious exec in documented arguments; haven't trawled source
