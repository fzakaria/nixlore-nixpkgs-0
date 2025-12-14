From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Revert "python3Packages.speechbrain: disable on Darwin due to broken sentencepiece"
Date: Sun, 14 Dec 2025 02:07:17 +0000
Message-ID: <470582.patch.9b2a5d795e95@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582/commits/9b2a5d795e953d366e80579ff272a99196ce1840
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a524af41d3fe137486fdccd8901d2e148b66eb75.
---
 pkgs/development/python-modules/speechbrain/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
index 7116f21df73d..cd49c5dee1d6 100644
--- a/pkgs/development/python-modules/speechbrain/default.nix
+++ b/pkgs/development/python-modules/speechbrain/default.nix
@@ -67,9 +67,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/speechbrain/speechbrain/releases/tag/v${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
-    badPlatforms = [
-      # See https://github.com/NixOS/nixpkgs/issues/466092
-      lib.systems.inspect.patterns.isDarwin
-    ];
   };
 }
