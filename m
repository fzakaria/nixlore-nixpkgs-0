From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanstalkd: fix build with gcc15
Date: Mon, 20 Apr 2026 09:18:52 +0000
Message-ID: <511694.patch.8804e49936b9@nixpkgs.nixlore.dev>
In-Reply-To: <511694@nixpkgs.nixlore.dev>
References: <511694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511694/commits/8804e49936b90595e5928b6f17e193d80a5ff22f
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beanstalkd/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beanstalkd/package.nix b/pkgs/by-name/be/beanstalkd/package.nix
index 8daaf3911ce8..bca64619cf03 100644
--- a/pkgs/by-name/be/beanstalkd/package.nix
+++ b/pkgs/by-name/be/beanstalkd/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   installShellFiles,
   nixosTests,
 }:
@@ -11,12 +12,20 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "beanstalkd";
 
   src = fetchFromGitHub {
-    owner = "kr";
+    owner = "beanstalkd";
     repo = "beanstalkd";
     rev = "v${finalAttrs.version}";
     hash = "sha256-xoudhPad4diGGE8iZaY1/4LiENlKT2dYcIR6wlQdlTU=";
   };
 
+  patches = [
+    # Fix build with GCC 15, remove after next update
+    (fetchpatch {
+      url = "https://github.com/beanstalkd/beanstalkd/commit/85070765.patch";
+      hash = "sha256-QDDypvrQtjlG7iPE0GfvpZMActIw1gRx36+BpZ6WjMw=";
+    })
+  ];
+
   hardeningDisable = [ "fortify" ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
