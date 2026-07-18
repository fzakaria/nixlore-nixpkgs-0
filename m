From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colima: add docker dependency to fix error when starting with default container runtime
Date: Sat, 18 Jul 2026 09:08:24 +0000
Message-ID: <543167.patch.f512cfaac66e@nixpkgs.nixlore.dev>
In-Reply-To: <543167@nixpkgs.nixlore.dev>
References: <543167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543167/commits/f512cfaac66eec2b91440a0da2715c2653787464
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colima/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index b3532a64a7ca..038eeaa827b0 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -10,6 +10,7 @@
   makeWrapper,
   procps,
   qemu,
+  docker,
   testers,
   colima,
 }:
@@ -66,6 +67,7 @@ buildGoModule (finalAttrs: {
             # Suppress warning on `colima start`: https://github.com/abiosoft/colima/issues/1333
             lima-full
             qemu
+            docker
           ]
           ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
         )
