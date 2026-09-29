From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] avahi: switch to finalAttrs
Date: Tue, 29 Sep 2026 03:07:41 +0000
Message-ID: <568093.patch.f6eca0142ee9@nixpkgs.nixlore.dev>
In-Reply-To: <568093@nixpkgs.nixlore.dev>
References: <568093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568093/commits/f6eca0142ee9c35751bb0d44cff0aefae92a07aa
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2040a680430e5ab3b95d69648a056ef069ca4b75)
---
 pkgs/by-name/av/avahi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index 9391869da180..f64aff25f347 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -26,12 +26,12 @@
   withPython ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "avahi${lib.optionalString withLibdnssdCompat "-compat"}";
   version = "0.8";
 
   src = fetchurl {
-    url = "https://github.com/lathiat/avahi/releases/download/v${version}/avahi-${version}.tar.gz";
+    url = "https://github.com/lathiat/avahi/releases/download/v${finalAttrs.version}/avahi-${finalAttrs.version}.tar.gz";
     sha256 = "1npdixwxxn3s9q1f365x9n9rc5xgfz39hxf23faqvlrklgbhj0q6";
   };
 
@@ -305,4 +305,4 @@ stdenv.mkDerivation rec {
       # "CVE-2024-52615: Avahi Wide-Area DNS Uses Constant Source Port"
     ];
   };
-}
+})
