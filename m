From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvmi: drop fuse dependency
Date: Sat, 11 Jul 2026 21:39:46 +0000
Message-ID: <540865.patch.ad63215eab08@nixpkgs.nixlore.dev>
In-Reply-To: <540865@nixpkgs.nixlore.dev>
References: <540865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540865/commits/ad63215eab08ede37cb9bc3d628b28054c086a64
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libvmi has an optional feature that depends on FUSE 2. We can just disable it here, given that FUSE 2 is now deprecated.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libvmi/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libvmi/package.nix b/pkgs/by-name/li/libvmi/package.nix
index 53680ff18971..1619409ed4d4 100644
--- a/pkgs/by-name/li/libvmi/package.nix
+++ b/pkgs/by-name/li/libvmi/package.nix
@@ -13,9 +13,6 @@
   json_c,
   libvirt,
 
-  withVMIFS ? true,
-  fuse,
-
   legacyKVM ? false,
   libkvmi,
 
@@ -67,13 +64,11 @@ stdenv.mkDerivation {
     libvirt
   ]
   ++ lib.optionals xenSupport [ xen ]
-  ++ lib.optionals (!legacyKVM) [ libkvmi ]
-  ++ lib.optionals withVMIFS [ fuse ];
+  ++ lib.optionals (!legacyKVM) [ libkvmi ];
 
   configureFlags =
     lib.optionals (!xenSupport) [ "--disable-xen" ]
-    ++ lib.optionals legacyKVM [ "--enable-kvm-legacy" ]
-    ++ lib.optionals withVMIFS [ "--enable-vmifs" ];
+    ++ lib.optionals legacyKVM [ "--enable-kvm-legacy" ];
 
   # libvmi uses dlopen() for the xen libraries, however autoPatchelfHook doesn't work here
   postFixup = lib.optionalString xenSupport ''
