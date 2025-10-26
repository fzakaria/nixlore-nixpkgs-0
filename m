From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kraft: build with xen tag for Linux
Date: Sun, 26 Oct 2025 09:18:34 +0000
Message-ID: <455762.patch.33c3c3cb4db2@nixpkgs.nixlore.dev>
In-Reply-To: <455762@nixpkgs.nixlore.dev>
References: <455762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455762/commits/33c3c3cb4db2ba50959a78272dd5026be4d9d222
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also set Go tags and ldflags similar to the upstream build.
---
 pkgs/by-name/kr/kraft/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index c1407861969f..4b9908787a3f 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -8,6 +8,8 @@
   pkg-config,
   btrfs-progs,
   gpgme,
+  xen,
+  yajl,
   nix-update-script,
 }:
 
@@ -33,6 +35,8 @@ buildGoModule rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     btrfs-progs
+    xen
+    yajl
   ];
 
   vendorHash = "sha256-1rdpyOJVeyzYT0WHJbeqO3aH15FN1/9iQ9bEsjWwn4c=";
@@ -40,9 +44,22 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
+    "-X kraftkit.sh/internal/cli/kraft.sentryDsn="
+    "-X kraftkit.sh/internal/version.buildTime=1970-01-01T00:00:00Z"
+    "-X kraftkit.sh/internal/version.commit=nixpkgs"
     "-X kraftkit.sh/internal/version.version=${version}"
   ];
 
+  tags = [
+    "containers_image_storage_stub"
+    "containers_image_openpgp"
+    "netgo"
+    "osusergo"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "xen"
+  ];
+
   subPackages = [
     "cmd/kraft"
   ]
