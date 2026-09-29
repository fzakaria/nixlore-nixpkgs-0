From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] pulseaudio: remove redundant rm
Date: Tue, 29 Sep 2026 02:58:18 +0000
Message-ID: <568091.patch.946637b29c96@nixpkgs.nixlore.dev>
In-Reply-To: <568091@nixpkgs.nixlore.dev>
References: <568091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568091/commits/946637b29c96589a99d4392d3bf982b7c2711293
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ace917493ecd5a456668d73897dd55966acfd256)
---
 pkgs/by-name/pu/pulseaudio/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index f6b6db937bc5..06426bcb81c3 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -268,7 +268,6 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionalString libOnly ''
       find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
       find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
-      rm -r $out/{.bin-unwrapped,etc,lib/pulse-*,lib/pulseaudio}
     ''
     + ''
       moveToOutput lib/cmake "$dev"
