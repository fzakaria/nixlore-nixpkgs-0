From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] libimobiledevice: use gitUpdater for the tagged release
Date: Wed, 18 Nov 2026 20:06:38 +0000
Message-ID: <590055.patch.7b3e6160b0c5@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/7b3e6160b0c578b7cb864ac4190da46eba355523
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version is a release tag (tag = version), but unstableGitUpdater looks for the newest commit and asks update-source-version to write a 1.4.0-unstable-DATE version with a commit rev. The source is fetched by tag, so the bot stops with "Failed to replace source revision". gitUpdater follows the release tags instead. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/li/libimobiledevice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libimobiledevice/package.nix b/pkgs/by-name/li/libimobiledevice/package.nix
index 9320772113f8..719388e6b8c1 100644
--- a/pkgs/by-name/li/libimobiledevice/package.nix
+++ b/pkgs/by-name/li/libimobiledevice/package.nix
@@ -12,7 +12,7 @@
   libtatsu,
   libusbmuxd,
   libimobiledevice-glue,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     homepage = "https://github.com/libimobiledevice/libimobiledevice";
