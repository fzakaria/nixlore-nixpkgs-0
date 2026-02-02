From: "fsagbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_p11: 0.3.1 -> 0.6.1
Date: Mon, 02 Feb 2026 07:59:58 +0000
Message-ID: <486187.patch.0d608ae588eb@nixpkgs.nixlore.dev>
In-Reply-To: <486187@nixpkgs.nixlore.dev>
References: <486187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486187/commits/0d608ae588eb9ad178d28cb2985489c7393dd1cd
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pam_p11/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pa/pam_p11/package.nix b/pkgs/by-name/pa/pam_p11/package.nix
index 4c6e1dfde2e9..b1506d664f92 100644
--- a/pkgs/by-name/pa/pam_p11/package.nix
+++ b/pkgs/by-name/pa/pam_p11/package.nix
@@ -12,26 +12,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pam_p11";
-  version = "0.3.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "OpenSC";
     repo = "pam_p11";
     rev = "pam_p11-${finalAttrs.version}";
-    sha256 = "1caidy18rq5zk82d51x8vwidmkhwmanf3qm25x1yrdlbhxv6m7lk";
+    hash = "sha256-BYpZM+j0F5qtbkNdAk2qAczGTBlXe87FLBzKwp7fw7U=";
   };
 
-  patches = [
-    # fix with openssl 3.x
-    # https://github.com/OpenSC/pam_p11/pull/22
-    (fetchpatch {
-      name = "OpenSC-pam_p11-pull-22.patch";
-      url = "https://github.com/OpenSC/pam_p11/compare/cd4eba2e921e1c2f93cde71922a76af99376246c...debd4f7acfaf998cfe4002e0be5c35ad9a9591b5.patch";
-      excludes = [ ".github/build.sh" ];
-      hash = "sha256-bm/agnBgvrr8L8yoGK4gzBqOGgsNWf9NIgcNJG7proE=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
