From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-cli: fix riscv64-linux build
Date: Fri, 28 Aug 2026 10:29:01 +0000
Message-ID: <557351.patch.adf8f2189e8b@nixpkgs.nixlore.dev>
In-Reply-To: <557351@nixpkgs.nixlore.dev>
References: <557351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557351/commits/adf8f2189e8b707a5be84598314c0e1f71ba97f6
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-cli/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
index 59ae9d870d4d..ab97c501adbe 100644
--- a/pkgs/by-name/ar/arduino-cli/package.nix
+++ b/pkgs/by-name/ar/arduino-cli/package.nix
@@ -47,6 +47,10 @@ let
           "TestParseReferenceCores"
           "TestPlatformSearch"
           "TestPlatformSearchSorting"
+        ]
+        # This test fails with "platform is not available for your OS"
+        ++ lib.optionals (!stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.isAarch) [
+          "TestFindPlatformReleaseDependencies"
         ];
       in
       ''
