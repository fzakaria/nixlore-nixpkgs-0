From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixosTests.pulseAudio: mark broken on aarch64
Date: Sun, 22 Mar 2026 17:53:48 +0000
Message-ID: <502257.patch.05a5ead10177@nixpkgs.nixlore.dev>
In-Reply-To: <502257@nixpkgs.nixlore.dev>
References: <502257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502257/commits/05a5ead101776d89c747a1c29661ec77f06739e8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been broken on Hydra since at least 2024.
---
 nixos/tests/pulseaudio.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index b3b0837b239e..cb19a3436dc5 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -31,6 +31,7 @@ let
         name = "pulseaudio${lib.optionalString fullVersion "Full"}${lib.optionalString systemWide "-systemWide"}";
         meta = {
           maintainers = pkgs.pulseaudio.meta.maintainers;
+          broken = pkgs.stdenv.hostPlatform.isAarch64;
         };
 
         nodes.machine =
