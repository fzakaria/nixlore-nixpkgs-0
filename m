From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] miniupnpd: switch to finalAttrs
Date: Wed, 23 Sep 2026 14:48:43 +0000
Message-ID: <566225.patch.2a29df9b744b@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/2a29df9b744b9e303fc9b96f29e5ed2ec0e8cde8
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miniupnpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miniupnpd/package.nix b/pkgs/by-name/mi/miniupnpd/package.nix
index e4bd3d9fbbe1..2e03182ccc6c 100644
--- a/pkgs/by-name/mi/miniupnpd/package.nix
+++ b/pkgs/by-name/mi/miniupnpd/package.nix
@@ -46,12 +46,12 @@ let
       }
       .${firewall};
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "miniupnpd";
   version = "2.3.10";
 
   src = fetchurl {
-    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${version}.tar.gz";
+    url = "https://miniupnp.tuxfamily.org/files/miniupnpd-${finalAttrs.version}.tar.gz";
     sha256 = "sha256-+cNO02MvtgzSSN1Yl72YR5oQOnVoiwVsovBp5oqzKYc=";
   };
 
@@ -126,4 +126,4 @@ stdenv.mkDerivation rec {
     mainProgram = "miniupnpd";
     maintainers = with lib.maintainers; [ liff ];
   };
-}
+})
