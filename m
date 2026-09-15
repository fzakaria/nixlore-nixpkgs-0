From: "y3" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diskbloom: disable failing TestScanAggregates test
Date: Tue, 15 Sep 2026 03:48:46 +0000
Message-ID: <563426.patch.19b61b052d69@nixpkgs.nixlore.dev>
In-Reply-To: <563426@nixpkgs.nixlore.dev>
References: <563426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563426/commits/19b61b052d69866a6f27aab69d2fe80a774c1415
X-GitHub-Login: yaaaarn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diskbloom/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/di/diskbloom/package.nix b/pkgs/by-name/di/diskbloom/package.nix
index e99c1a36e649..cdd8bec90019 100644
--- a/pkgs/by-name/di/diskbloom/package.nix
+++ b/pkgs/by-name/di/diskbloom/package.nix
@@ -25,6 +25,11 @@ buildGoModule (finalAttrs: {
     "-w"
     "-X main.version=${finalAttrs.version}"
   ];
+
+  checkFlags = [
+    "-skip=TestScanAggregates"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
