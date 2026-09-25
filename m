From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/bittorrent: work around transmission ip family bug
Date: Fri, 25 Sep 2026 20:15:08 +0000
Message-ID: <566944.patch.e02eb6ee6e25@nixpkgs.nixlore.dev>
In-Reply-To: <566944@nixpkgs.nixlore.dev>
References: <566944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566944/commits/e02eb6ee6e25ce24bb59119fc340fef3d9f70e0f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bind to :: to avoid selecting an ipv6 src addr for ipv4 http requests.
---
 nixos/tests/bittorrent.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/bittorrent.nix b/nixos/tests/bittorrent.nix
index 274766a96e81..84ae77c31c81 100644
--- a/nixos/tests/bittorrent.nix
+++ b/nixos/tests/bittorrent.nix
@@ -28,6 +28,9 @@ let
         settings = {
           dht-enabled = false;
           message-level = 2;
+          # Avoid binding IPv4 HTTP requests to an automatically selected IPv6 address.
+          # https://github.com/transmission/transmission/issues/7229
+          bind-address-ipv6 = "::";
           inherit download-dir;
         };
       };
