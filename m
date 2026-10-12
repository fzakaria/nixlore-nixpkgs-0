From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "podman, docker: use systemdLibs with compression support"
Date: Mon, 12 Oct 2026 20:52:38 +0000
Message-ID: <573367.patch.ecf0bc51fa91@nixpkgs.nixlore.dev>
In-Reply-To: <573367@nixpkgs.nixlore.dev>
References: <573367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573367/commits/ecf0bc51fa91be841bfe363df4229027013d2cf0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit b22442c18010a750af965b7b00acaadc067206b9 in favour
of #571072.
---
 pkgs/applications/virtualization/docker/default.nix | 4 +---
 pkgs/by-name/po/podman/package.nix                  | 8 +++-----
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 07af82a70979..ef25ff110dd1 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -64,8 +64,6 @@ let
       versionCheckHook,
     }:
     let
-      systemdLibs' = systemdLibs.override { withCompression = true; };
-
       docker-meta = {
         license = lib.licenses.asl20;
         maintainers = with lib.maintainers; [
@@ -190,7 +188,7 @@ let
           ++ lib.optionals (lib.versionAtLeast version "29.0.0") [ nftables ]
           ++ lib.optionals withLvm [ lvm2 ]
           ++ lib.optionals withBtrfs [ btrfs-progs ]
-          ++ lib.optionals withSystemd [ systemdLibs' ]
+          ++ lib.optionals withSystemd [ systemdLibs ]
           ++ lib.optionals withSeccomp [ libseccomp ];
 
           postPatch = ''
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 2cc4690a53f0..b4f15df2ebc2 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -11,6 +11,7 @@
   libapparmor,
   libseccomp,
   libselinux,
+  # TODO: investigate why changing from `systemd` to `systemdMinimal` breaks `podman logs`
   systemdLibs,
   nixosTests,
   python3,
@@ -39,9 +40,6 @@
   coreutils,
   runtimeShell,
 }:
-let
-  systemdLibs' = systemdLibs.override { withCompression = true; };
-in
 buildGoModule (finalAttrs: {
   pname = "podman";
   version = "5.8.8";
@@ -84,7 +82,7 @@ buildGoModule (finalAttrs: {
     libapparmor
     libseccomp
     libselinux
-    systemdLibs'
+    systemdLibs
   ];
 
   env = {
@@ -136,7 +134,7 @@ buildGoModule (finalAttrs: {
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     RPATH=$(patchelf --print-rpath $out/bin/.podman-wrapped)
-    patchelf --set-rpath "${lib.makeLibraryPath [ systemdLibs' ]}":$RPATH $out/bin/.podman-wrapped
+    patchelf --set-rpath "${lib.makeLibraryPath [ systemdLibs ]}":$RPATH $out/bin/.podman-wrapped
     substituteInPlace "$out/share/systemd/user/podman-user-wait-network-online.service" \
       --replace-fail sleep '${coreutils}/bin/sleep' \
       --replace-fail /bin/sh '${runtimeShell}'
