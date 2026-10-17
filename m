From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] s6-networking: drop bearssl support
Date: Sat, 17 Oct 2026 08:00:58 +0000
Message-ID: <575167.patch.16e010b89f49@nixpkgs.nixlore.dev>
In-Reply-To: <575167@nixpkgs.nixlore.dev>
References: <575167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575167/commits/16e010b89f49adc5c572d0a0470d3a31a3925866
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/skaware-packages/s6-networking/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/skaware-packages/s6-networking/default.nix b/pkgs/development/skaware-packages/s6-networking/default.nix
index c972b2920be2..e325c245621b 100644
--- a/pkgs/development/skaware-packages/s6-networking/default.nix
+++ b/pkgs/development/skaware-packages/s6-networking/default.nix
@@ -7,17 +7,16 @@
   s6-dns,
 
   # Whether to build the TLS/SSL tools and what library to use
-  # acceptable values: "bearssl", "libressl", false
-  sslSupport ? "bearssl",
+  # See "Requirements" section on https://skarnet.org/software/s6-networking/
+  # acceptable values: "libressl", false
+  sslSupport ? "libressl",
   libressl,
-  bearssl,
 }:
 
 let
   sslSupportEnabled = sslSupport != false;
   sslLibs = {
     libressl = libressl;
-    bearssl = bearssl;
   };
 
 in
