From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] procps: add missing phase hooks
Date: Wed, 03 Sep 2025 12:17:57 +0000
Message-ID: <439832.patch.ec8cebbdc94f@nixpkgs.nixlore.dev>
In-Reply-To: <439832@nixpkgs.nixlore.dev>
References: <439832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439832/commits/ec8cebbdc94fddab2c7d0a7a5368d14f87aec77f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/procps-ng/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index f162cf0cfd00..03ce13abe1bc 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -54,8 +54,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = lib.optionalString watchOnly ''
+    runHooks preInstall
+
     install -m 0755 -D src/watch $out/bin/watch
     install -m 0644 -D man/watch.1 $out/share/man/man1/watch.1
+
+    runHooks postInstall
   '';
 
   # no obvious exec in documented arguments; haven't trawled source
