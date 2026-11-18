From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falco: do not use cmakeFlagsArray
Date: Wed, 18 Nov 2026 19:41:43 +0000
Message-ID: <590044.patch.d296cc1eea29@nixpkgs.nixlore.dev>
In-Reply-To: <590044@nixpkgs.nixlore.dev>
References: <590044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590044/commits/d296cc1eea291cd1b424d9079a5a6cf911d751e8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With __structuredAttrs, cmakeFlags is the (only) array that should be used.
---
 pkgs/by-name/fa/falco/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/falco/package.nix b/pkgs/by-name/fa/falco/package.nix
index 56fb58eba0ba..5d819da48812 100644
--- a/pkgs/by-name/fa/falco/package.nix
+++ b/pkgs/by-name/fa/falco/package.nix
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir falco-rules
     tar -xzf ${rules} -C falco-rules
 
-    cmakeFlagsArray+=(
+    cmakeFlags+=(
       "-DFALCOSECURITY_LIBS_SOURCE_DIR=$(pwd)/libs-src"
       "-DDRIVER_SOURCE_DIR=$(pwd)/libs-src/driver"
       "-DFALCOSECURITY_RULES_FALCO_PATH=$(pwd)/falco-rules/falco_rules.yaml"
