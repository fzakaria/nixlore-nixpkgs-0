From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.bc-mbedtls: mark as vulnerable
Date: Sat, 17 Oct 2026 09:16:20 +0000
Message-ID: <575193.patch.79408fe80cc2@nixpkgs.nixlore.dev>
In-Reply-To: <575193@nixpkgs.nixlore.dev>
References: <575193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575193/commits/79408fe80cc24b97f604d1543d76d410e96b2d2b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/linphone/bc-mbedtls/default.nix     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
index 28b5858e8f15..e262ad151db5 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
@@ -79,5 +79,12 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ naxdy ];
+    knownVulnerabilities = [
+      ''
+        bc-mbedtls is a fork of mbedtls 3.6.1, which does not keep up with security fixes in mainline mbedtls.
+        mbedtls 3.6.1 was released 2024-08-30, with the linphone fork receiving a total of 10 commits since, most of which build fixes rather than security fixes.
+        For more information of potential security issues of such ancient mbedtls, see https://nvd.nist.gov/vuln/search?cpeFilterMode=cpe&cpeName=cpe:2.3:a:arm:mbed_tls:3.6.1:*:*:*:*:*:*:*
+      ''
+    ];
   };
 }
