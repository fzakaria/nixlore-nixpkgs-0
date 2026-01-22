From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Containerd: fix(oci): apply absolute symlink resolution to /etc/group #12925
Date: Thu, 22 Jan 2026 16:56:31 +0000
Message-ID: <482748.patch.d57fb22fa355@nixpkgs.nixlore.dev>
In-Reply-To: <482748@nixpkgs.nixlore.dev>
References: <482748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482748/commits/d57fb22fa35527e6622afcb06d08e0cdf01aacf6
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/containerd/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
index 56bd3bed8ec1..4e27d8fa8f16 100644
--- a/pkgs/by-name/co/containerd/package.nix
+++ b/pkgs/by-name/co/containerd/package.nix
@@ -46,6 +46,11 @@ buildGoModule rec {
       url = "https://github.com/containerd/containerd/commit/9bbb1309f051e54b51484fa0efbfe93e26223a2d.patch";
       hash = "sha256-QK+WGJRjJxro26MF04yGYcfAtNvoAZqAUYg8UzEOVqM=";
     })
+    (fetchpatch2 {
+      # fix(oci): apply absolute symlink resolution to /etc/group #12925
+      url = "https://github.com/containerd/containerd/commit/fc406dbc5ce50d05e37557e58eb00106d416b014.patch";
+      hash = "sha256-Z/3GJHyrhv6UbGsFMzwLJljz4O68GLSvojRBjo/GEpI=";
+    })
   ];
 
   postPatch = ''
