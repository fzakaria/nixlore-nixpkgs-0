From: "DDoSolitary" <DDoSolitary@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: add igvm support
Date: Fri, 20 Nov 2026 07:46:46 +0000
Message-ID: <590758.patch.c4a8cca5fd99@nixpkgs.nixlore.dev>
In-Reply-To: <590758@nixpkgs.nixlore.dev>
References: <590758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590758/commits/c4a8cca5fd99d8f3418b57d5973e0eb538aae371
X-GitHub-Login: DDoSolitary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qemu/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index be5822e4ef36..21de2fe85d19 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -98,6 +98,8 @@
   valgrind-light,
   brlttySupport ? !minimal && !stdenv.hostPlatform.isDarwin,
   brltty,
+  igvmSupport ? !minimal,
+  libigvm,
   pluginsSupport ? !stdenv.hostPlatform.isStatic,
   enableDocs ? !minimal || toolsOnly,
   enableTools ? !minimal || toolsOnly,
@@ -249,6 +251,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals capstoneSupport [ capstone ]
   ++ lib.optionals valgrindSupport [ valgrind-light ]
   ++ lib.optionals brlttySupport [ brltty ]
+  ++ lib.optionals igvmSupport [ libigvm ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
 
   # QEMU uses Meson and Ninja but still wants Make to be the entrypoint.
@@ -347,6 +350,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional u2fEmuSupport "--enable-u2f"
   ++ lib.optional capstoneSupport "--enable-capstone"
   ++ lib.optional brlttySupport "--enable-brlapi"
+  ++ lib.optional igvmSupport "--enable-igvm"
   ++ lib.optional (!pluginsSupport) "--disable-plugins"
   ++ lib.optional (!enableBlobs) "--disable-install-blobs"
   ++ lib.optional userOnly "--disable-system"
