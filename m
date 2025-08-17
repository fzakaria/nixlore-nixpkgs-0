From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] element-desktop: fix sandbox build on darwin
Date: Sun, 17 Aug 2025 17:03:49 +0000
Message-ID: <434509.patch.bef1d61d35ff@nixpkgs.nixlore.dev>
In-Reply-To: <434509@nixpkgs.nixlore.dev>
References: <434509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434509/commits/bef1d61d35ff5eb9a969b16379b4e42141c1453d
X-GitHub-Login: wiwiwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fe08e9fa5fd40700af43d90dcbed97b3d48c1000)
---
 pkgs/by-name/el/element-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index 53b8b350136a..1338f31f5874 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -77,6 +77,11 @@ stdenv.mkDerivation (
       runHook postConfigure
     '';
 
+    # Workaround for darwin sandbox build failure: "Error: listen EPERM: operation not permitted ..tsx..."
+    preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export TMPDIR="$(mktemp -d)"
+    '';
+
     buildPhase = ''
       runHook preBuild
 
