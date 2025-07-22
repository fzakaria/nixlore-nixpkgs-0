From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qemu: add valgrind support (disabled by default)
Date: Tue, 22 Jul 2025 16:45:55 +0000
Message-ID: <427506.patch.1e259ef462d9@nixpkgs.nixlore.dev>
In-Reply-To: <427506@nixpkgs.nixlore.dev>
References: <427506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427506/commits/1e259ef462d91bcbba5b5d448e3290b413fe9eaf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping it disabled by default because it's a debug feature, but it's
a useful thing to provide as an option.
---
 pkgs/applications/virtualization/qemu/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index e37809a8e6f5..dda07cb984dc 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -94,6 +94,8 @@
   canokey-qemu,
   capstoneSupport ? !minimal,
   capstone,
+  valgrindSupport ? false,
+  valgrind-light,
   pluginsSupport ? !stdenv.hostPlatform.isStatic,
   enableDocs ? !minimal || toolsOnly,
   enableTools ? !minimal || toolsOnly,
@@ -248,7 +250,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals smbdSupport [ samba ]
   ++ lib.optionals uringSupport [ liburing ]
   ++ lib.optionals canokeySupport [ canokey-qemu ]
-  ++ lib.optionals capstoneSupport [ capstone ];
+  ++ lib.optionals capstoneSupport [ capstone ]
+  ++ lib.optionals valgrindSupport [ valgrind-light ];
 
   dontUseMesonConfigure = true; # meson's configurePhase isn't compatible with qemu build
   dontAddStaticConfigureFlags = true;
