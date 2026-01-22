From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Containerd: Patch for fix(oci): handle absolute symlinks in rootfs user lookup https://github.com/containerd/containerd/pull/12732
Date: Thu, 22 Jan 2026 16:56:29 +0000
Message-ID: <482748.patch.58d3acf3264c@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748/commits/58d3acf3264c4129e93543c95fe6c2ff346e4335
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index cbc5bdfe5c3d..56bd3bed8ec1 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -5,6 +5,7 @@
   btrfs-progs,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch2,
   go-md2man,
   kubernetes,
   nix-update-script,
@@ -31,6 +32,22 @@ buildGoModule rec {
     hash = "sha256-fDOfN0XESrBTDW7Nxj9niqU93BQ5/JaGLwAR3u6Xaik=";
   };
 
+  patches = [
+    # fix(oci): handle absolute symlinks in rootfs user lookup
+    # https://github.com/containerd/containerd/pull/12732
+    (fetchpatch2 {
+      # PR #12732 commit 85b5418… (the actual fix)
+      url = "https://github.com/containerd/containerd/commit/85b5418ef5a6adeac95c910bf8c33ae0fb7bbecb.patch";
+      hash = "sha256-M6kxUbf8JECta8pfFlvZ7F51ZS4aK9IEkwy7kbfdHM0=";
+    })
+
+    (fetchpatch2 {
+      # PR #12732 commit 9bbb130… (tests / coverage)
+      url = "https://github.com/containerd/containerd/commit/9bbb1309f051e54b51484fa0efbfe93e26223a2d.patch";
+      hash = "sha256-QK+WGJRjJxro26MF04yGYcfAtNvoAZqAUYg8UzEOVqM=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs .
   ''
