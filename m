From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qemu: enable ceph support by default
Date: Mon, 27 Apr 2026 14:22:58 +0000
Message-ID: <514045.patch.b4b87a834647@nixpkgs.nixlore.dev>
In-Reply-To: <514045@nixpkgs.nixlore.dev>
References: <514045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514045/commits/b4b87a83464771d5588ade4f39161df36f9ecf16
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In situations where you use something like Incus in NixOS or other fancy
virtualization software, using Ceph filesystems there will require QEMU
to support it.

There's no good reason to exclude it except if Ceph becomes cumbersome
to maintain.

Change-Id: I30f1fc1626baab369dac7192b20d3f35130f83ed
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/qe/qemu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qe/qemu/package.nix b/pkgs/by-name/qe/qemu/package.nix
index 458471b83f4c..ce0fa2f786bb 100644
--- a/pkgs/by-name/qe/qemu/package.nix
+++ b/pkgs/by-name/qe/qemu/package.nix
@@ -67,7 +67,7 @@
   usbredir,
   xenSupport ? false,
   xen,
-  cephSupport ? false,
+  cephSupport ? !minimal,
   ceph,
   glusterfsSupport ? false,
   glusterfs,
