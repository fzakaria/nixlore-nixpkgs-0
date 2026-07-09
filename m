From: =?utf-8?q?Jan_D=C3=BCpmeier?= <github@jan.duepmeier.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: add extraPackages parameter
Date: Thu, 09 Jul 2026 01:03:17 +0000
Message-ID: <539772.patch.45b4e6369c11@nixpkgs.nixlore.dev>
In-Reply-To: <539772@nixpkgs.nixlore.dev>
References: <539772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539772/commits/45b4e6369c1114405a3d4d90bc6e80cd398ef1e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new parameter `extraPackages` to add extra packages
to the PATH.
Some podman-desktop extensions (e.g. Openshift Local) need extra tooling
to work.
This parameter allows to the extra tooling to the PATH.

(cherry picked from commit e9d79fb37d1ad235eedead2536f38a519f65aed3)
---
 pkgs/by-name/po/podman-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index f56f89ad40c1..db9e96ea33f4 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -17,6 +17,7 @@
   gnugrep,
   podman,
   krunkit,
+  extraPackages ? [ ],
 }:
 
 let
@@ -122,7 +123,9 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase =
     let
       prefixPackages = lib.makeBinPath (
-        [ podman ] ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
+        [ podman ]
+        ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
+        ++ extraPackages
       );
       commonWrapperArgs = "--prefix PATH : ${prefixPackages}";
     in
