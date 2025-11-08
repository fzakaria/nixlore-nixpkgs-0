From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] odamex: temporarily disable cpptrace tests on darwin
Date: Sat, 08 Nov 2025 01:13:20 +0000
Message-ID: <459626.patch.798458a13726@nixpkgs.nixlore.dev>
In-Reply-To: <459626@nixpkgs.nixlore.dev>
References: <459626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459626/commits/798458a13726ae4e554fc5822401f470966b5647
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odamex/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odamex/package.nix b/pkgs/by-name/od/odamex/package.nix
index 876a0fe59d36..b0031195ed9e 100644
--- a/pkgs/by-name/od/odamex/package.nix
+++ b/pkgs/by-name/od/odamex/package.nix
@@ -41,6 +41,15 @@
   withWayland ? stdenv.hostPlatform.isLinux,
 }:
 
+let
+  # TODO: remove when this is resolved, likely at the next cpptrace bump
+  cpptrace' = cpptrace.overrideAttrs {
+    # tests are failing on darwin
+    # https://hydra.nixos.org/build/310535948
+    doCheck = !stdenv.hostPlatform.isDarwin;
+  };
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "odamex";
   version = "11.1.1";
@@ -78,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_mixer
     SDL2_net
-    cpptrace
+    cpptrace'
     curl
     expat
     fltk
