From: "Scott Edlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: fix verbose state logging
Date: Thu, 13 Nov 2025 16:49:48 +0000
Message-ID: <461306.patch.d0a19bcb7097@nixpkgs.nixlore.dev>
In-Reply-To: <461306@nixpkgs.nixlore.dev>
References: <461306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461306/commits/d0a19bcb709724889796184911cc1df54fd23067
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0b6e110d2caa..00a2ea68a00a 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -226,8 +226,8 @@ in
                   echo "Waiting for Tailscale State = Running or systemd timeout"
                   ;;
               esac
+              echo "State = $state"
             fi
-            echo "State = $state"
             lastState="$state"
             sleep .5
           done
