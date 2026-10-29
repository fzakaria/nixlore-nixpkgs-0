From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: correctly disable PIE on microblaze
Date: Thu, 29 Oct 2026 08:25:09 +0000
Message-ID: <580426.patch.ed299fb578f1@nixpkgs.nixlore.dev>
In-Reply-To: <580426@nixpkgs.nixlore.dev>
References: <580426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580426/commits/ed299fb578f19e48811f258547370fc94f6af7d7
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 39e6512bf9d6..0490e4f87979 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -218,6 +218,9 @@ stdenv.mkDerivation (
       ++ lib.optionals (stdenv.cc.libc != null) [
         "BUILD_LDFLAGS=-Wl,-rpath,${stdenv.cc.libc}/lib"
         "OBJDUMP=${stdenv.cc.bintools.bintools}/bin/objdump"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isMicroBlaze [
+        "no-pie-ldflag=-no-pie"
       ];
 
     postInstall = (args.postInstall or "") + ''
