From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris_unwrapped: fix crash at launch
Date: Mon, 09 Nov 2026 06:35:19 +0000
Message-ID: <585282.patch.c7d32bc90499@nixpkgs.nixlore.dev>
In-Reply-To: <585282@nixpkgs.nixlore.dev>
References: <585282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585282/commits/c7d32bc90499a115398f2a68521962f6b32f143f
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lutris-unwrapped/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index 46c906b3a14a..774a056c2bd0 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -2,6 +2,7 @@
   python3Packages,
   lib,
   fetchFromGitHub,
+  fetchpatch,
 
   # build inputs
   atk,
@@ -72,6 +73,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-4mNknvfJQJEPZjQoNdKLQcW4CI93D6BUDPj8LtD940A=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-GnomeDesktop-AttributeError.patch";
+      url = "https://github.com/lutris/lutris/commit/fd91646fbae9b0f7ce90fb5d7dda34e8f13856fe.patch";
+      hash = "sha256-FCIEawp58JR9ImsFod2TMvWdXo2PmBi+4eoJz7rgcMo=";
+    })
+  ];
+
   pyproject = false;
 
   nativeBuildInputs = [
