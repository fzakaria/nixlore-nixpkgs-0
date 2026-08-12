From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] rPackages: include libintl on darwin
Date: Wed, 12 Aug 2026 22:46:19 +0000
Message-ID: <552051.patch.f12c2fc81912@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/f12c2fc819121bb6675b84ff2a62cf74169c989a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index ba52773dfeb8..f2996454af47 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -4,6 +4,7 @@
   R,
   xvfb-run,
   util-linux,
+  libintl,
 }:
 
 attrs:
@@ -27,6 +28,9 @@ stdenv.mkDerivation (
         util-linux
         xvfb-run
       ];
+    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+      libintl
+    ];
 
     enableParallelBuilding = true;
 
