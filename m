From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snapshot: apply glycin3OptionalUsrPatch
Date: Tue, 09 Dec 2025 21:15:58 +0000
Message-ID: <469403.patch.63c3842b375f@nixpkgs.nixlore.dev>
In-Reply-To: <469403@nixpkgs.nixlore.dev>
References: <469403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469403/commits/63c3842b375f213b70a9a68251dd4ee7eb0e14ce
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snapshot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snapshot/package.nix b/pkgs/by-name/sn/snapshot/package.nix
index 8c8a480bfeb1..f4e0e8622292 100644
--- a/pkgs/by-name/sn/snapshot/package.nix
+++ b/pkgs/by-name/sn/snapshot/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Fix paths in glycin library
     libglycin.passthru.glycin3PathsPatch
+    # Make /usr optional in glycin library
+    libglycin.passthru.glycin3OptionalUsrPatch
   ];
 
   cargoVendorDir = "vendor";
