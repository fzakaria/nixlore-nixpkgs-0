From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] vorta: add passthru.updateScript
Date: Sun, 02 Aug 2026 22:05:28 +0000
Message-ID: <548595.patch.08b063e91c12@nixpkgs.nixlore.dev>
In-Reply-To: <548595@nixpkgs.nixlore.dev>
References: <548595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548595/commits/08b063e91c1248292f5b5aa2d1b88ca1f73664ca
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/vorta/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/vo/vorta/package.nix b/pkgs/by-name/vo/vorta/package.nix
index 8bdb5653e1d7..f61d71b3168d 100644
--- a/pkgs/by-name/vo/vorta/package.nix
+++ b/pkgs/by-name/vo/vorta/package.nix
@@ -6,6 +6,7 @@
   qt6Packages,
   borgbackup,
   versionCheckHook,
+  nix-update-script,
   makeFontsConf,
 }:
 
@@ -94,6 +95,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "tests/network_manager/test_darwin.py"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     changelog = "https://github.com/borgbase/vorta/releases/tag/v${finalAttrs.version}";
     description = "Desktop Backup Client for Borg";
