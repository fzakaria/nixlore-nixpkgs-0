From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-manual: fix build with Linux 7.3
Date: Sun, 25 Oct 2026 20:13:41 +0000
Message-ID: <578964.patch.dc520b5ac4d4@nixpkgs.nixlore.dev>
In-Reply-To: <578964@nixpkgs.nixlore.dev>
References: <578964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578964/commits/dc520b5ac4d4aeda81f56ef02d8b420675cea690
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most recent bump to the linuxPackages_latest causes this package to fail, due to an introduction of `os.environ["srctree"]` without a fallback. `build-sphinx-wrapper` defines `srctree` with the default value `"."`, so lets set it before invoking the script.
---
 pkgs/by-name/li/linux-manual/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index e764f6f0c9a2..115991d18411 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
 
     # avoid Makefile because it checks for unnecessary Python dependencies
     KBUILD_BUILD_TIMESTAMP="$(date -u -d "@$SOURCE_DATE_EPOCH")" \
+    # Expected by the script, default value is '.'
+    srctree="." \
     tools/docs/sphinx-build-wrapper mandocs
 
     runHook postBuild
