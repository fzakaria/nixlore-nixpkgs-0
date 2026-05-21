From: "Jesse Wattenbarger" <jwatt@broken.watch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deps-fnl: fix interpreter path finding
Date: Thu, 21 May 2026 17:45:08 +0000
Message-ID: <522737.patch.7a8366f0b932@nixpkgs.nixlore.dev>
In-Reply-To: <522737@nixpkgs.nixlore.dev>
References: <522737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522737/commits/7a8366f0b93268ac85ab436bd3af2ca3bb777faf
X-GitHub-Login: jjwatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix how finding the path to the fennel interpreter works so that it
works in all environments.
---
 pkgs/by-name/de/deps-fnl/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
index 82aeae7a2a6a..7e68091c21c7 100644
--- a/pkgs/by-name/de/deps-fnl/package.nix
+++ b/pkgs/by-name/de/deps-fnl/package.nix
@@ -17,18 +17,21 @@ stdenv.mkDerivation rec {
   };
 
   dontBuild = true;
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
+    mkdir -p $out/bin $out/libexec
+    cp deps $out/libexec/deps
+
     # deps requires argv0 to be fennel as an executable lua script
     # skipping the luarocks wrapper is fine here
-    fennelLua=$(echo ${luaPackages.fennel}/fennel*/fennel/*/bin/fennel)
-    substitute deps $out/bin/deps \
-      --replace-fail '#!/usr/bin/env fennel' "#!$fennelLua"
-    chmod +x $out/bin/deps
+    fennelCli=$(find "${luaPackages.fennel}" -type f -path "*/bin/fennel" | head -n 1)
+    cat << EOF > $out/bin/deps
+      #!/bin/sh
+      exec "${luaPackages.lua}/bin/lua" "$fennelCli" "$out/libexec/deps" "\$@"
+    EOF
 
+    chmod +x $out/bin/deps
     runHook postInstall
   '';
 
