From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdctags: fix version, modernize
Date: Sat, 26 Sep 2026 22:26:41 +0000
Message-ID: <567260.patch.b489b8cafc68@nixpkgs.nixlore.dev>
In-Reply-To: <567260@nixpkgs.nixlore.dev>
References: <567260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567260/commits/b489b8cafc687376d2323d47be1865a0986364cb
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdctags/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/md/mdctags/package.nix b/pkgs/by-name/md/mdctags/package.nix
index 390e2996cb78..ae7117a5febd 100644
--- a/pkgs/by-name/md/mdctags/package.nix
+++ b/pkgs/by-name/md/mdctags/package.nix
@@ -6,13 +6,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "mdctags";
-  version = "unstable-2020-06-11"; # v0.1.0 does not build with our rust version
+  version = "0.1.0-unstable-2020-07-11"; # v0.1.0 does not build with our rust version
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "wsdjeg";
     repo = "mdctags.rs";
     rev = "0ed9736ea0c77e6ff5b560dda46f5ed0a983ed82";
-    sha256 = "14gryhgh9czlkfk75ml0620c6v8r74i6h3ykkkmc7gx2z8h1jxrb";
+    hash = "sha256-K3cZIPqiv8PqnNMPaCI5GW3DgDCA1nKmm/SzBB/0+ZE=";
   };
 
   cargoHash = "sha256-xg9tBBo3Al8x0HkgRnfdZybcjaHsNMv/Ot3NwGiHkBg=";
