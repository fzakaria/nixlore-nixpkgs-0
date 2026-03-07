From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixosTests.freetube.wayland: mark as completely broken
Date: Sat, 07 Mar 2026 16:29:35 +0000
Message-ID: <497616.patch.1d85cf22c427@nixpkgs.nixlore.dev>
In-Reply-To: <497616@nixpkgs.nixlore.dev>
References: <497616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497616/commits/1d85cf22c4279408fa9cda46708bff5997209f68
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wayland test fails on both x86 and aarch64.
---
 nixos/tests/freetube.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/freetube.nix b/nixos/tests/freetube.nix
index 1d4b59a03102..7a946cf80adc 100644
--- a/nixos/tests/freetube.nix
+++ b/nixos/tests/freetube.nix
@@ -35,8 +35,9 @@ let
           "${name}" = machine;
         };
         meta.maintainers = with pkgs.lib.maintainers; [ kirillrdy ];
-        # time-out on ofborg
-        meta.broken = pkgs.stdenv.hostPlatform.isAarch64;
+        # 'Your Subscription list is currently empty' never appears on screen on wayland
+        # on either x86_64 or aarch64.
+        meta.broken = name == "wayland";
         enableOCR = true;
 
         testScript = ''
