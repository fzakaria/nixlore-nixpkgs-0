From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/72] nixos/test-driver: add remaining tests to passthru.tests
Date: Sat, 18 Apr 2026 10:52:22 +0000
Message-ID: <511133.patch.df17d7a14942@nixpkgs.nixlore.dev>
In-Reply-To: <511133@nixpkgs.nixlore.dev>
References: <511133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511133/commits/df17d7a1494204c6a9475b3330ae82a99e7161d2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/default.nix b/nixos/lib/test-driver/default.nix
index 69967ccf325e..f68d1f041810 100644
--- a/nixos/lib/test-driver/default.nix
+++ b/nixos/lib/test-driver/default.nix
@@ -67,9 +67,8 @@ buildPythonApplication {
     tesseract4
   ];
 
-  passthru.tests = {
-    inherit (nixosTests.nixos-test-driver) driver-timeout;
-  };
+  # containers test requires extra nix features that are not available in ofborg.
+  passthru.tests = removeAttrs nixosTests.nixos-test-driver [ "containers" ];
 
   doCheck = true;
 
