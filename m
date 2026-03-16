From: "Michaili K" <git@michaili.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtas: fix gcc15 build
Date: Mon, 16 Mar 2026 10:56:21 +0000
Message-ID: <500370.patch.fe0dfd7ab4d7@nixpkgs.nixlore.dev>
In-Reply-To: <500370@nixpkgs.nixlore.dev>
References: <500370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500370/commits/fe0dfd7ab4d711a4c9390d9164c9b60bcb22f909
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtas/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
index f200e7a760e8..73b0593ae33b 100644
--- a/pkgs/by-name/li/libtas/package.nix
+++ b/pkgs/by-name/li/libtas/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
+  fetchpatch2,
   autoreconfHook,
   pkg-config,
   SDL2,
@@ -36,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/clementgallet/libTAS/commit/779ff0fb0f3accfc62949680d85ecf96b28d18ef.patch";
       hash = "sha256-xAaTWIXt8FkMu6GE5mBWtLypROFZ1aEqmBTtG+6rTWk=";
     })
+    # Fix build with gcc15
+    (fetchpatch2 {
+      url = "https://github.com/clementgallet/libTAS/commit/9699b158c522cf778bcdf626d0520fdd0a8b83aa.patch?full_index=1";
+      hash = "sha256-vM1f6rvKIFyzEGJ7k+b/Zp4gAv8u6mdDUD5evV+hCJU=";
+    })
   ];
 
   nativeBuildInputs = [
