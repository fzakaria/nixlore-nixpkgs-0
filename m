From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: add more dependencies to default enclosure
Date: Tue, 07 Jul 2026 03:23:42 +0000
Message-ID: <539133.patch.5b59e30c8a74@nixpkgs.nixlore.dev>
In-Reply-To: <539133@nixpkgs.nixlore.dev>
References: <539133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539133/commits/5b59e30c8a74a28644ac65b7d5d201eca5d5b386
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allow users to access the following functionality out of the
box:

- podman-compose for container sets;
- kind to create containerized Kubernetes clusters;
- kubectl to interact with kubernetes clusters via API.

These are supposed to be cheap in terms of closure size increase. Some
other optional runtime dependencies like Lima or Docker are more
expensive and arguably not as widely used or desired. For those, we may
add `extraPackages ? []` or `with{Feature} ? false` arguments later.

The expected closure size increase is around 100MB.
---
 pkgs/by-name/po/podman-desktop/package.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index f56f89ad40c1..f5754eb0b8c4 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -7,6 +7,8 @@
   nodejs-slim_24,
   pnpm_10,
   fetchPnpmDeps,
+  kind,
+  kubectl,
   pnpmConfigHook,
   darwin,
   nix-update-script,
@@ -15,7 +17,9 @@
   nix,
   jq,
   gnugrep,
+  which,
   podman,
+  podman-compose,
   krunkit,
 }:
 
@@ -122,7 +126,14 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase =
     let
       prefixPackages = lib.makeBinPath (
-        [ podman ] ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
+        [
+          kind
+          kubectl
+          podman
+          podman-compose
+          which
+        ]
+        ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
       );
       commonWrapperArgs = "--prefix PATH : ${prefixPackages}";
     in
