From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfs-ganesha: 15.7 -> 15.9
Date: Tue, 27 Oct 2026 11:45:10 +0000
Message-ID: <579630.patch.0653a43219c2@nixpkgs.nixlore.dev>
In-Reply-To: <579630@nixpkgs.nixlore.dev>
References: <579630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579630/commits/0653a43219c200868cd04b16eee690732b2979b0
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  3 +++
 pkgs/by-name/nf/nfs-ganesha/package.nix       | 19 +++----------------
 2 files changed, 6 insertions(+), 16 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4f64702bfee1..3f0e0ed1f508 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -294,6 +294,9 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `nfs-ganesha` has been updated to 15.9.
+  Support for the 9P file system has been removed in 15.9.
+
 - `podman` has been updated to Podman 6.
   - BoltDB support was dropped. Podman has been automatically migrating to SQLite since 5.8.0 on system reboots.
   - `iptables` support was dropped, Podman now unconditionally uses its `nftables` backend.
diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 342f08a21403..106e0c8d60b8 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -27,19 +27,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nfs-ganesha";
-  version = "15.7"; # nixpkgs-update: no auto update
+  version = "15.9"; # nixpkgs-update: no auto update
 
   outputs = [
     "out"
     "man"
-    "tools"
   ];
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
     repo = "nfs-ganesha";
     tag = "V${finalAttrs.version}";
-    hash = "sha256-HN6As5qWzDhMLWgGpNR9pOVYKTlDa3wTv6rLAuTqApU=";
+    hash = "sha256-vyRKYsTidvn/ONwfIg5X1cAwOG76OozUSn4ouiGYGR4=";
     fetchSubmodules = true;
   };
 
@@ -101,10 +100,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional useCeph ceph;
 
-  postPatch = ''
-    substituteInPlace src/tools/mount.9P --replace-fail "/bin/mount" "/usr/bin/env mount"
-  '';
-
   postFixup = ''
     patchelf --add-rpath $out/lib $out/bin/ganesha.nfsd
     patchelf --add-rpath $out/lib $out/lib/libganesha_nfsd.so
@@ -115,10 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchelf --add-rpath $out/lib $out/lib/libganesha_rados_urls.so
   '';
 
-  postInstall = ''
-    install -Dm755 ../tools/mount.9P $tools/bin/mount.9P
-  ''
-  + lib.optionalString useDbus ''
+  postInstall = lib.optionalString useDbus ''
     # Policy for D-Bus statistics interface
     install -Dm644 $src/src/scripts/ganeshactl/org.ganesha.nfsd.conf $out/etc/dbus-1/system.d/org.ganesha.nfsd.conf
   '';
@@ -130,10 +122,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.lgpl3Plus;
     mainProgram = "ganesha.nfsd";
-    outputsToInstall = [
-      "out"
-      "man"
-      "tools"
-    ];
   };
 })
