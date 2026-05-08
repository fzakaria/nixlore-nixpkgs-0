From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-tag-overlay: fix build with gcc 15
Date: Fri, 08 May 2026 09:55:39 +0000
Message-ID: <517997.patch.2dd08b70f202@nixpkgs.nixlore.dev>
In-Reply-To: <517997@nixpkgs.nixlore.dev>
References: <517997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517997/commits/2dd08b70f202198c9484541f164a8b6f9d855665
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-tag-overlay/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ri/river-tag-overlay/package.nix b/pkgs/by-name/ri/river-tag-overlay/package.nix
index 69d950312bb5..f4e409a41326 100644
--- a/pkgs/by-name/ri/river-tag-overlay/package.nix
+++ b/pkgs/by-name/ri/river-tag-overlay/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromSourcehut,
   fetchpatch,
+  fetchpatch2,
   wayland,
   pixman,
   pkg-config,
@@ -26,6 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://git.sr.ht/~leon_plickat/river-tag-overlay/commit/791eaadf46482121a4c811ffba13d03168d74d8f.patch";
       sha256 = "CxSDcweHGup1EF3oD/2vhP6RFoeYorj0BwmlgA3tbPE=";
     })
+    # Specify argument types for C23 compatibility (gcc 15).
+    (fetchpatch2 {
+      url = "https://git.sr.ht/~leon_plickat/river-tag-overlay/commit/b7d9232f9106c6d2c3ecce802495f14069ce3406.patch";
+      hash = "sha256-/fNpVPY09zwwymS/VNaonqX7jtdflC3Iot5R26VsTTw=";
+    })
   ];
 
   buildInputs = [
