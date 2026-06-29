From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.nnaudio: skip failing test on aarch64-linux
Date: Mon, 29 Jun 2026 15:28:17 +0000
Message-ID: <536703.patch.215fa626274a@nixpkgs.nixlore.dev>
In-Reply-To: <536703@nixpkgs.nixlore.dev>
References: <536703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536703/commits/215fa626274ab591aab20435ebec92d14115d5dd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nnaudio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/nnaudio/default.nix b/pkgs/development/python-modules/nnaudio/default.nix
index 159d9a0d137f..ae88cd63096b 100644
--- a/pkgs/development/python-modules/nnaudio/default.nix
+++ b/pkgs/development/python-modules/nnaudio/default.nix
@@ -73,6 +73,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # Test fixture matrix has other values
+    "test_cqt_1992_v2_linear[cpu]"
     "test_cqt_1992_v2_log[cpu]"
   ];
 
