From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/murmur: Add a whitelist of ports Murmur may bind to
Date: Sat, 22 Aug 2026 00:06:35 +0000
Message-ID: <555242.patch.f7ef98f646e6@nixpkgs.nixlore.dev>
In-Reply-To: <555242@nixpkgs.nixlore.dev>
References: <555242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555242/commits/f7ef98f646e6e159eaf55e9f6d502d397b9a11cf
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index 1bd7da5ecd97..c4988576c234 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -402,6 +402,10 @@ in
         RestrictNamespaces = true;
         RestrictSUIDSGID = true;
         RestrictRealtime = true;
+        SocketBindAllow = [
+          "${toString cfg.port}"
+        ];
+        SocketBindDeny = "any";
         SystemCallArchitectures = "native";
         SystemCallFilter = "@system-service";
         UMask = 27;
