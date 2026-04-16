From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autodiff: fix darwin build
Date: Thu, 16 Apr 2026 12:21:07 +0000
Message-ID: <510572.patch.c897b8d91553@nixpkgs.nixlore.dev>
In-Reply-To: <510572@nixpkgs.nixlore.dev>
References: <510572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510572/commits/c897b8d9155323ba4252174b534e7d40ae57b3e7
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autodiff/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/autodiff/package.nix b/pkgs/by-name/au/autodiff/package.nix
index e5859b8bb848..a2828df1ab2f 100644
--- a/pkgs/by-name/au/autodiff/package.nix
+++ b/pkgs/by-name/au/autodiff/package.nix
@@ -19,6 +19,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-hKIufS5o5tfsbVchwTJxms1n5Im1iTfY3KGWD1s5g9M=";
   };
 
+  # BUILD file exists and darwin can't deal with case insensitive collisions
+  preConfigure = ''
+    cmakeBuildDir=alt_build
+  '';
+
   nativeBuildInputs = [
     cmake
     eigen
