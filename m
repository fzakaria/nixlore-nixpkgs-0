From: "Christoph Jabs" <christoph.jabs@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mftrace: patch for GCC15 to fix linux build
Date: Wed, 25 Mar 2026 07:43:48 +0000
Message-ID: <503280.patch.9fd154c7a912@nixpkgs.nixlore.dev>
In-Reply-To: <503280@nixpkgs.nixlore.dev>
References: <503280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503280/commits/9fd154c7a912aa44ebb78b1672421fff9169779e
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mf/mftrace/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mf/mftrace/package.nix b/pkgs/by-name/mf/mftrace/package.nix
index 13810a4c2e4e..98aafdba2ee4 100644
--- a/pkgs/by-name/mf/mftrace/package.nix
+++ b/pkgs/by-name/mf/mftrace/package.nix
@@ -8,6 +8,7 @@
   fontforge,
   potrace,
   texlive,
+  fetchpatch2,
 }:
 
 /*
@@ -34,6 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "02ik25aczkbi10jrjlnxby3fmixxrwm2k5r4fkfif3bjfym7nqbc";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "gcc-15.patch";
+      url = "https://salsa.debian.org/debian/mftrace/-/raw/628987e5ce8bdab737f9fbc730a75fdd29ce81d2/debian/patches/gcc-15.patch";
+      hash = "sha256-eTDohSGzy2hxZmpAXiYaAk3DBnrXduNum0fO6bHGUQw=";
+    })
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
