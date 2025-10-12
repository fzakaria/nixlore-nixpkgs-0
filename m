From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: match perl libc with target platform
Date: Sun, 12 Oct 2025 17:28:17 +0000
Message-ID: <451408.patch.3c6752c94b20@nixpkgs.nixlore.dev>
In-Reply-To: <451408@nixpkgs.nixlore.dev>
References: <451408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451408/commits/3c6752c94b2092146b6c24e294da2443c6f11ccb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test suite depends on perl being linked to the same flavor of libc as
the tested openssl binaries because some test cases compare libc error
strings from openssl with those returned by strerror() as executed by
the perl build.
---
 pkgs/top-level/all-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c1220b992d3c..bcaea8f515c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8347,7 +8347,10 @@ with pkgs;
     conf = ../development/libraries/openssl/3.0/legacy.cnf;
   };
 
-  inherit (callPackages ../development/libraries/openssl { })
+  inherit
+    (callPackages ../development/libraries/openssl {
+      perl = (if stdenv.targetPlatform.isMusl then pkgsMusl.perl else perl);
+    })
     openssl_1_1
     openssl_3
     openssl_3_6
