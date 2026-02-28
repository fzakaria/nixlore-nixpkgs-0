From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.pulseaudio.*: mark broken on aarch64-linux
Date: Sat, 28 Feb 2026 22:07:16 +0000
Message-ID: <495326.patch.4ae593608b95@nixpkgs.nixlore.dev>
In-Reply-To: <495326@nixpkgs.nixlore.dev>
References: <495326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495326/commits/4ae593608b953f40b64ca6c1c04c69069bd971d2
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They fail with:

    qemu-system-aarch64: Virtio VGA not available
---
 nixos/tests/pulseaudio.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index c7791090cedb..7d45afd6a2d5 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -31,6 +31,7 @@ let
         name = "pulseaudio${lib.optionalString fullVersion "Full"}${lib.optionalString systemWide "-systemWide"}";
         meta = with pkgs.lib.maintainers; {
           maintainers = [ synthetica ] ++ pkgs.pulseaudio.meta.maintainers;
+          broken = pkgs.stdenv.hostPlatform.isAarch64;
         };
 
         nodes.machine =
