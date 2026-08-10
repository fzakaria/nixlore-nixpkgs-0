From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] ovmf: fix eval on unsupported systems
Date: Mon, 10 Aug 2026 14:31:03 +0000
Message-ID: <551162.patch.2df5c9aeaed0@nixpkgs.nixlore.dev>
In-Reply-To: <551162@nixpkgs.nixlore.dev>
References: <551162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551162/commits/2df5c9aeaed0ff8db30157d9371cd03cfb903909
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
index 035fa814b072..aa0e71380764 100644
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
@@ -143,6 +143,10 @@ edk2.mkDerivation projectDscPath (finalAttrs: {
     maintainers = with lib.maintainers; [
       messemar
     ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 })
