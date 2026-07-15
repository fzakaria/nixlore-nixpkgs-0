From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnat13: reapply trampoline patch
Date: Wed, 15 Jul 2026 20:32:43 +0000
Message-ID: <542352.patch.1526eeed3a5b@nixpkgs.nixlore.dev>
In-Reply-To: <542352@nixpkgs.nixlore.dev>
References: <542352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542352/commits/1526eeed3a5be01db435db3817835deade860817
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/patches/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 5dbb716713c2..02bf294db332 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -160,6 +160,10 @@ optionals noSysDirs (
   .${majorVersion} or [ ]
 )
 
+++ optional (
+  is13 && langAda && stdenv.targetPlatform.isDarwin
+) ./13/gnat13-aarch64-darwin-trampoline.patch
+
 ++ optional (targetPlatform.isWindows || targetPlatform.isCygwin) (fetchpatch {
   name = "libstdc-fix-compilation-in-freestanding-win32.patch";
   url = "https://inbox.sourceware.org/gcc-patches/20250922182808.2599390-2-corngood@gmail.com/raw";
