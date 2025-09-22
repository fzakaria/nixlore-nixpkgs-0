From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] moltenvk: use the nixpkgs deployment target instead of the hardcoded one
Date: Mon, 22 Sep 2025 02:20:57 +0000
Message-ID: <445119.patch.ed1bf3bb645a@nixpkgs.nixlore.dev>
In-Reply-To: <445119@nixpkgs.nixlore.dev>
References: <445119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445119/commits/ed1bf3bb645ae9bda895a193016c5f28e67e01b5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moltenvk/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index 576cab57fa59..69e7480aff5a 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -51,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   postPatch = ''
+    # Update the deployment target for the minimum target used by nixpkgs.
+    while IFS= read -d "" proj; do
+      echo "Updating deployment target to ${stdenv.hostPlatform.darwinMinVersion}: $proj"
+      substituteInPlace "$proj" \
+        --replace-fail 'MACOSX_DEPLOYMENT_TARGET = 10.15' "MACOSX_DEPLOYMENT_TARGET = $MACOSX_DEPLOYMENT_TARGET"
+    done < <(grep -Z -rl --include=project.pbxproj MACOSX_DEPLOYMENT_TARGET)
+
     # Move `mvkGitRevDerived.h` to a stable location
     substituteInPlace Scripts/gen_moltenvk_rev_hdr.sh \
       --replace-fail '$'''{BUILT_PRODUCTS_DIR}' "$NIX_BUILD_TOP/$sourceRoot/build/include" \
