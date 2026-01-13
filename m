From: =?utf-8?q?Jan_D=C3=BCpmeier?= <github@jan.duepmeier.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: add extraPackages parameter
Date: Tue, 13 Jan 2026 16:02:18 +0000
Message-ID: <479730.patch.e9d79fb37d1a@nixpkgs.nixlore.dev>
In-Reply-To: <479730@nixpkgs.nixlore.dev>
References: <479730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479730/commits/e9d79fb37d1ad235eedead2536f38a519f65aed3
X-GitHub-Login: jduepmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds a new parameter `extraPackages` to add extra packages
to the PATH.
Some podman-desktop extensions (e.g. Openshift Local) need extra tooling
to work.
This parameter allows to the extra tooling to the PATH.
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
