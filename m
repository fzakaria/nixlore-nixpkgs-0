From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libopaque: fix build with liboprf
Date: Tue, 02 Sep 2025 15:45:37 +0000
Message-ID: <439603.patch.03f9437e6bd7@nixpkgs.nixlore.dev>
In-Reply-To: <439603@nixpkgs.nixlore.dev>
References: <439603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439603/commits/03f9437e6bd7b2a052464bcea58204bfe1cc9d7b
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopaque/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libopaque/package.nix b/pkgs/by-name/li/libopaque/package.nix
index 81ee5e4174c9..f348997dd8d3 100644
--- a/pkgs/by-name/li/libopaque/package.nix
+++ b/pkgs/by-name/li/libopaque/package.nix
@@ -28,6 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
     liboprf
   ];
 
+  # expand_message_xmd has been renamed to oprf_expand_message_xmd in liboprf
+  # TODO: remove in the next release
+  postPatch = ''
+    substituteInPlace opaque.c \
+      --replace-fail 'expand_message_xmd' 'oprf_expand_message_xmd'
+  '';
+
   postInstall = ''
     mkdir -p ${placeholder "out"}/lib/pkgconfig
     cp ../libopaque.pc ${placeholder "out"}/lib/pkgconfig/
