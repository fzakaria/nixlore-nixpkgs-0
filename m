From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] numr: mark broken on aarch64-linux
Date: Sat, 07 Nov 2026 18:13:34 +0000
Message-ID: <584618.patch.07a108c8c181@nixpkgs.nixlore.dev>
In-Reply-To: <584618@nixpkgs.nixlore.dev>
References: <584618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584618/commits/07a108c8c181d263b80f51f91e45471b4aace7ff
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nu/numr/package.nix b/pkgs/by-name/nu/numr/package.nix
index e594f7b7eff1..5878c30c8ed8 100644
--- a/pkgs/by-name/nu/numr/package.nix
+++ b/pkgs/by-name/nu/numr/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -47,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       matthiasbeyer
     ];
     badPlatforms = [ "aarch64-darwin" ];
+    # the crate `...` requires panic strategy `abort` which is incompatible with this crate's strategy of `unwind`
+    broken = stdenv.hostPlatform.isAarch64;
     mainProgram = "numr";
   };
 })
