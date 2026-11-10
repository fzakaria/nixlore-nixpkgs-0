From: "aur3l14no" <muzhi.yu1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shadowsocks-rust: use pkg-config on darwin too
Date: Tue, 10 Nov 2026 02:01:16 +0000
Message-ID: <585861.patch.3b32cba307d0@nixpkgs.nixlore.dev>
In-Reply-To: <585861@nixpkgs.nixlore.dev>
References: <585861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585861/commits/3b32cba307d08e7573acd405dde8928ddeb52f5d
X-GitHub-Login: aur3l14no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

91056808f5 added zstd and aws-lc for every platform but pkg-config for
Linux only, so on darwin aws-lc-sys cannot find the system aws-lc and the
build fails. The Linux derivations are unchanged.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/sh/shadowsocks-rust/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shadowsocks-rust/package.nix b/pkgs/by-name/sh/shadowsocks-rust/package.nix
index 6d882c4d8737..32c687338a36 100644
--- a/pkgs/by-name/sh/shadowsocks-rust/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-rust/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Lwc/TYs4cfN3W/Wc74lL0nqD6LCbwDWfMnPyhiXoR+k=";
 
-  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     zstd
