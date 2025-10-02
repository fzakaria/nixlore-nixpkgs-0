From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] signal-desktop: build ringrtc with rust 1.89
Date: Thu, 02 Oct 2025 11:58:37 +0000
Message-ID: <447978.patch.56d2fd8ccc25@nixpkgs.nixlore.dev>
In-Reply-To: <447978@nixpkgs.nixlore.dev>
References: <447978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447978/commits/56d2fd8ccc25f6bca4641b930b563d1fd77755fc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes build error:

   Compiling zkgroup v0.9.0 (https://github.com/signalapp/libsignal?tag=v0.78.3#9e2bcb2a)
error[E0658]: use of unstable library feature `result_flattening`
    --> src/rust/src/webrtc/audio_device_module.rs:1532:14
     |
1532 |             .flatten()
     |              ^^^^^^^
     |
     = note: see issue #70142 <https://github.com/rust-lang/rust/issues/70142> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `ringrtc` (lib) due to 1 previous error
---
 pkgs/by-name/si/signal-desktop/ringrtc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
index ad0c5223c2d6..daab08a7be29 100644
--- a/pkgs/by-name/si/signal-desktop/ringrtc.nix
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -1,5 +1,5 @@
 {
-  rustPlatform,
+  rustPackages_1_89,
   lib,
   fetchFromGitHub,
   cmake,
@@ -18,7 +18,7 @@ let
     buildSharedLibs = false;
   };
 in
-rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_89.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ringrtc";
   version = "2.58.1";
 
