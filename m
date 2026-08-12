From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: enable strictDeps
Date: Wed, 12 Aug 2026 11:19:22 +0000
Message-ID: <551829.patch.ef9c2659632a@nixpkgs.nixlore.dev>
In-Reply-To: <551829@nixpkgs.nixlore.dev>
References: <551829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551829/commits/ef9c2659632abe5d8ea1f84d852d85bcbb9b8711
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 3012bccba8d7..355b5a55d852 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -320,6 +320,8 @@ pipe
         depsTargetTarget
         ;
 
+      strictDeps = true;
+
       preConfigure = (callFile ./common/pre-configure.nix { }) + ''
         ln -sf ${libxcrypt}/include/crypt.h libsanitizer/sanitizer_common/crypt.h
       '';
