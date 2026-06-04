From: "will" <will.bradshaw50@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: fix typo in dependency webrtc-sys
Date: Thu, 04 Jun 2026 02:09:03 +0000
Message-ID: <527819.patch.688448f15aaa@nixpkgs.nixlore.dev>
In-Reply-To: <527819@nixpkgs.nixlore.dev>
References: <527819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527819/commits/688448f15aaa36657dadefffcc39e6a597a4e621
X-GitHub-Login: wra-bradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- this fixes codex builds on macos with case sensitive nix stores
- this is patched by the bazel packaging upstream
(https://github.com/openai/codex/blob/80b65e99457344f5f05fb4948eb35c6b1d320e3f/patches/webrtc-sys_hermetic_darwin_sysroot.patch#L22)
- this brings that patch to our cargo based packaging
---
 pkgs/by-name/co/codex/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 56ebb1faba9f..205af3c44ae2 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -55,8 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # but nixpkgs provides libwebrtc as a shared library.
     # use LK_CUSTOM_WEBRTC to point to the packaged library and adjust linking
     # to use the shared library instead
+    # also, fix a typo (Appkit -> AppKit) in https://github.com/juberti-oai/rust-sdks/blob/main/webrtc-sys/build.rs
     substituteInPlace $cargoDepsCopy/*/webrtc-sys-*/build.rs \
-      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc"
+      --replace-fail "cargo:rustc-link-lib=static=webrtc" "cargo:rustc-link-lib=dylib=webrtc" \
+      --replace-fail "cargo:rustc-link-lib=framework=Appkit" "cargo:rustc-link-lib=framework=AppKit"
     substituteInPlace Cargo.toml \
       --replace-fail 'lto = "fat"' "" \
       --replace-fail 'codegen-units = 1' ""
