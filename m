From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kvmtool: fix build with musl
Date: Fri, 30 Oct 2026 15:18:47 +0000
Message-ID: <581013.patch.4bc55b69b119@nixpkgs.nixlore.dev>
In-Reply-To: <581013@nixpkgs.nixlore.dev>
References: <581013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581013/commits/4bc55b69b119349407286bdddaef86ed34bfe3d5
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/by-name/kv/kvmtool/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/kv/kvmtool/package.nix b/pkgs/by-name/kv/kvmtool/package.nix
index e12ea210f6bb..e6c2a936cd29 100644
--- a/pkgs/by-name/kv/kvmtool/package.nix
+++ b/pkgs/by-name/kv/kvmtool/package.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchgit,
+  fetchpatch,
   lib,
   dtc,
 }:
@@ -19,6 +20,15 @@ stdenv.mkDerivation {
     hash = "sha256-qdJiQiUiSpxaIUdpfBIyuqQz+5B8+3JVjBp57F6AbXo=";
   };
 
+  patches = [
+    # Fixes the build with musl, which has no pthread_attr_setaffinity_np; drop once kvmtool has it
+    (fetchpatch {
+      name = "set-vcpu-affinity-with-sched-setaffinity.patch";
+      url = "https://lore.kernel.org/kvm/20261130220543.70217-1-mikatammi@gmail.com/raw";
+      hash = "sha256-cKLOYXuXKiwtN9fPKf64kTgYxM7jmpLtErz2XzdMSfw=";
+    })
+  ];
+
   buildInputs = lib.optionals withLibfdt [ dtc ];
 
   # glibc 2.43 C23 const-preserving strchr/strstr macros
