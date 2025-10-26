From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] nixos/cupsd: lib.foldl -> lib.last
Date: Sun, 26 Oct 2025 11:13:01 +0000
Message-ID: <455792.patch.7bbf708c7f5b@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/7bbf708c7f5bb223e672516e2b5306bb389ede03
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index d98642621477..b165770e3315 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -138,7 +138,7 @@ let
     addresses:
     let
       splitAddress = addr: strings.splitString ":" addr;
-      extractPort = addr: builtins.foldl' (a: b: b) "" (splitAddress addr);
+      extractPort = addr: last (splitAddress addr);
     in
     map (address: strings.toInt (extractPort address)) addresses;
 
