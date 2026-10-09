From: "emily-lavender" <emily@foggy.city>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] deps-fnl: switch from luaPackages.fennel to fennel
Date: Fri, 09 Oct 2026 07:37:18 +0000
Message-ID: <572037.patch.3402113d38fe@nixpkgs.nixlore.dev>
In-Reply-To: <572037@nixpkgs.nixlore.dev>
References: <572037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572037/commits/3402113d38fe8b940ab888fc5a0c25307782ad6d
X-GitHub-Login: emily-lavender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deps-fnl/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/de/deps-fnl/package.nix b/pkgs/by-name/de/deps-fnl/package.nix
index 82aeae7a2a6a..a005a6809638 100644
--- a/pkgs/by-name/de/deps-fnl/package.nix
+++ b/pkgs/by-name/de/deps-fnl/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   stdenv,
-  luaPackages,
+  fennel,
 }:
 
 stdenv.mkDerivation rec {
@@ -16,18 +16,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-FrFeRbfK4sHd3pjiVDMrE8IpDKptZuwkTLMQ9hppVRY=";
   };
 
+  buildInputs = [ fennel ];
+
   dontBuild = true;
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    # deps requires argv0 to be fennel as an executable lua script
-    # skipping the luarocks wrapper is fine here
-    fennelLua=$(echo ${luaPackages.fennel}/fennel*/fennel/*/bin/fennel)
-    substitute deps $out/bin/deps \
-      --replace-fail '#!/usr/bin/env fennel' "#!$fennelLua"
-    chmod +x $out/bin/deps
+    install -Dm755 deps -t $out/bin
 
     runHook postInstall
   '';
