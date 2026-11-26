From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] citrix-workspace: retain the source tarball for rebuilds
Date: Thu, 26 Nov 2026 17:22:02 +0000
Message-ID: <593728.patch.abd1d8bb5b7d@nixpkgs.nixlore.dev>
In-Reply-To: <593728@nixpkgs.nixlore.dev>
References: <593728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593728/commits/abd1d8bb5b7d00bff7f95c262c98df1e181ddfab
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball must be downloaded manually. Keep a reference in the installed package so garbage collection does not force another download when rebuilding the same version.

https://github.com/NixOS/nixpkgs/pull/529980#discussion_r4697619551
---
 pkgs/by-name/ci/citrix-workspace/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 62bce3387729..bab881bc3ec0 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -446,6 +446,9 @@ stdenv.mkDerivation (finalAttrs: {
       install -Dm444 "$ICAInstDir/icons/000_Receiver_64.png" \
         $out/share/icons/hicolor/64x64/apps/Citrix-Receiver.png
 
+      # Keep the manually downloaded tarball available for rebuilds after garbage collection.
+      echo "$src" > "$out/share/workspace_dependencies.pin"
+
       runHook postInstall
     '';
 
