From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.ICU: ensure that check phase uses C++17 with GCC 16
Date: Thu, 24 Sep 2026 00:21:29 +0000
Message-ID: <566365.patch.19f5caf5b839@nixpkgs.nixlore.dev>
In-Reply-To: <566365@nixpkgs.nixlore.dev>
References: <566365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566365/commits/19f5caf5b839538bc22f18aa984ed72a3562b1fb
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even though ICU uses C++17 to build the main library, it doesn’t use it
to build its tests even though it needs it there too.
---
 pkgs/os-specific/darwin/by-name/ic/ICU/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
index c25fbbc03b78..80c8fe633e16 100644
--- a/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
+++ b/pkgs/os-specific/darwin/by-name/ic/ICU/package.nix
@@ -218,7 +218,7 @@ let
     # Some tests use `log(name)`, which clang identifies as potentially insecure.
     checkFlags = [
       "CFLAGS+=-Wno-format-security"
-      "CXXFLAGS+=-Wno-format-security"
+      "CXXFLAGS+=-Wno-format-security -std=c++17"
     ];
     checkTarget = "check";
   };
