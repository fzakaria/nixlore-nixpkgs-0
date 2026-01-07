From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] incus: patch lxc/rootfs directory to fix tmpfs-overlay
Date: Wed, 07 Jan 2026 05:12:01 +0000
Message-ID: <477631.patch.1af136f785fb@nixpkgs.nixlore.dev>
In-Reply-To: <477631@nixpkgs.nixlore.dev>
References: <477631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477631/commits/1af136f785fb5e5da7a772cc8a3e4fd744994f6b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incus/generic.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/in/incus/generic.nix b/pkgs/by-name/in/incus/generic.nix
index 364d4a7017a1..b47d29f3d04e 100644
--- a/pkgs/by-name/in/incus/generic.nix
+++ b/pkgs/by-name/in/incus/generic.nix
@@ -108,6 +108,17 @@ buildGoModule (finalAttrs: {
   # required for go-cowsql.
   CGO_LDFLAGS_ALLOW = "(-Wl,-wrap,pthread_create)|(-Wl,-z,now)";
 
+  # add our lxc location to incus's acceptable rootFsPaths
+  # this is necessary for tmpfs/tmpfs-overlay to work
+  postPatch =
+    if (lib.versionAtLeast finalAttrs.version "6.16") then
+      ''
+        substituteInPlace internal/server/device/disk.go \
+          --replace-fail '"/opt/incus/lib/lxc/rootfs/"' '"${lxc}/lib/lxc/rootfs/"'
+      ''
+    else
+      null;
+
   postBuild = ''
     # build docs
     mkdir -p .sphinx/deps
