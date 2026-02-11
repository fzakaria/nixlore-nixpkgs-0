From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hicolor-icon-theme: split output
Date: Wed, 11 Feb 2026 21:54:18 +0000
Message-ID: <489554.patch.71f2753d71c0@nixpkgs.nixlore.dev>
In-Reply-To: <489554@nixpkgs.nixlore.dev>
References: <489554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489554/commits/71f2753d71c089c8d33f3bc909d41e51a82253b0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hicolor-icon-theme/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hi/hicolor-icon-theme/package.nix b/pkgs/by-name/hi/hicolor-icon-theme/package.nix
index 5d1ce8baff39..77e81a6c1ae5 100644
--- a/pkgs/by-name/hi/hicolor-icon-theme/package.nix
+++ b/pkgs/by-name/hi/hicolor-icon-theme/package.nix
@@ -26,6 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ninja
   ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   setupHook = ./setup-hook.sh;
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
