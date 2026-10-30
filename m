From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.bc-mbedtls: mark as vulnerable
Date: Fri, 30 Oct 2026 02:59:28 +0000
Message-ID: <580788.patch.bbddcb789848@nixpkgs.nixlore.dev>
In-Reply-To: <580788@nixpkgs.nixlore.dev>
References: <580788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580788/commits/bbddcb789848b46dddac7c35a71d8bcf12ca1f65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 79408fe80cc24b97f604d1543d76d410e96b2d2b)
---
 .../instant-messengers/linphone/bc-mbedtls/default.nix     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix b/pkgs/applications/networking/instant-messengers/linphone/bc-mbedtls/default.nix
index 9172f6a0519c..2799a5a533ea 100644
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
