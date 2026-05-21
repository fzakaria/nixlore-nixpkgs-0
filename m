From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/bind: use `or []` instead of `lib.optionals` for attribute fallback
Date: Thu, 21 May 2026 18:05:42 +0000
Message-ID: <522745.patch.12afcd946faf@nixpkgs.nixlore.dev>
In-Reply-To: <522745@nixpkgs.nixlore.dev>
References: <522745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522745/commits/12afcd946faf1d79466345c16ef8a77358317d12
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/modules/services/networking/bind.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 1b5c799edffc..79fbd109ac1e 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -291,7 +291,7 @@ let
             lib.optionalAttrs (iface.ipv4 != null) {
               ${prefix} =
                 # Top merge
-                (lib.optionals (acc_0 ? ${prefix}) acc_0.${prefix})
+                (acc_0.${prefix} or [ ])
                 ++ [ "${host_octets} IN PTR ${hostname}.${domain}." ]
                 ++ (lib.optionals (iface ? domains) (
                   lib.foldlAttrs (
@@ -373,7 +373,7 @@ let
             in
             lib.optionalAttrs (iface.ipv6 != null) {
               ${prefix} =
-                (lib.optionals (acc_0 ? ${prefix}) acc_0.${prefix})
+                (acc_0.${prefix} or [ ])
                 ++ [ "${host_hexes} IN PTR ${hostname}.${domain}." ]
                 ++ (lib.optionals (iface ? domains) (
                   lib.foldlAttrs (
