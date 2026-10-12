From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/48] libkrun-efi: rely on Python environment splicing
Date: Mon, 12 Oct 2026 05:03:26 +0000
Message-ID: <573073.patch.d8152eded034@nixpkgs.nixlore.dev>
In-Reply-To: <573073@nixpkgs.nixlore.dev>
References: <573073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573073/commits/d8152eded034cf4bc0080259f9383f41340579f4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libkrun-efi/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
index 0e5a71d35063..751323f326cc 100644
--- a/pkgs/by-name/li/libkrun-efi/package.nix
+++ b/pkgs/by-name/li/libkrun-efi/package.nix
@@ -8,6 +8,7 @@
   libkrun-efi,
   moltenvk,
   pkg-config,
+  python3,
   buildPackages,
   rustc,
   rustPlatform,
@@ -50,7 +51,7 @@ let
       meson
       ninja
       pkg-config
-      (buildPackages.python3.withPackages (ps: [ ps.pyyaml ]))
+      (python3.withPackages (ps: [ ps.pyyaml ]))
     ];
 
     mesonFlags = [
