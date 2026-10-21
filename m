From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: fix Rust compiler errors
Date: Wed, 21 Oct 2026 07:24:58 +0000
Message-ID: <576716.patch.33b183a337e8@nixpkgs.nixlore.dev>
In-Reply-To: <576716@nixpkgs.nixlore.dev>
References: <576716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576716/commits/33b183a337e87b19a1b008211ca6e718f1db124e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index 75bbd7e90ea6..b403aadaeb3b 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -107,6 +107,12 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i '/iconutil/d' UI/CMakeLists.txt
 
+
+    # https://github.com/LadybirdBrowser/ladybird/pull/12751
+    # New Rust releases can deprecate APIs used by this snapshot.
+    substituteInPlace Meta/CMake/rust_crate.cmake \
+      --replace-fail 'set(RUSTC_TARGET_FLAGS -Dwarnings ' 'set(RUSTC_TARGET_FLAGS '
+
     # Upstream suffixes its reduced FFmpeg build to coexist with system FFmpeg.
     # Use nixpkgs' FFmpeg, which already provides the additional decoders.
     substituteInPlace Meta/CMake/check_for_dependencies.cmake \
