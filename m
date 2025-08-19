From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wgnlpy: don't build on darwin
Date: Tue, 19 Aug 2025 14:37:41 +0000
Message-ID: <435020.patch.08c622a79446@nixpkgs.nixlore.dev>
In-Reply-To: <435020@nixpkgs.nixlore.dev>
References: <435020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435020/commits/08c622a794468af795ff856bd0d65289babd612c
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

netlink is a linux only api
---
 pkgs/development/python-modules/wgnlpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/wgnlpy/default.nix b/pkgs/development/python-modules/wgnlpy/default.nix
index 11cb4e38b046..b1eed14963bf 100644
--- a/pkgs/development/python-modules/wgnlpy/default.nix
+++ b/pkgs/development/python-modules/wgnlpy/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage rec {
     description = "Netlink connector to WireGuard";
     homepage = "https://github.com/ArgosyLabs/wgnlpy";
     license = with lib.licenses; [ mit ];
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ marcel ];
   };
 }
