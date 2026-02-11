From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] zsnes: fix the build against `gcc-15`
Date: Wed, 11 Feb 2026 11:09:51 +0000
Message-ID: <489386.patch.5beb038fecab@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/5beb038fecab0aa214c95163d38b00dbbe9562e8
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` at `x86_640linux` as:

    chips/dsp3emu.c:31:23: error: 'bool' cannot be defined via 'typedef'
      31 | typedef unsigned char bool;
         |                       ^~~~
---
 pkgs/applications/emulators/zsnes/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/zsnes/default.nix b/pkgs/applications/emulators/zsnes/default.nix
index bf0a810f4866..2d54b9ec752c 100644
--- a/pkgs/applications/emulators/zsnes/default.nix
+++ b/pkgs/applications/emulators/zsnes/default.nix
@@ -60,7 +60,8 @@ stdenv.mkDerivation {
   # Workaround build failure on -fno-common toolchains:
   #   ld: initc.o:(.bss+0x28): multiple definition of `HacksDisable'; cfg.o:(.bss+0x59e3): first defined here
   # Use pre-c++17 standard (c++17 forbids throw annotations)
-  env.NIX_CFLAGS_COMPILE = "-fcommon -std=c++14";
+  # Use pre-c23: chips/dsp3emu.c:31:23: error: 'bool' cannot be defined via 'typedef'
+  env.NIX_CFLAGS_COMPILE = "-fcommon -std=c++14 -std=gnu17";
 
   preConfigure = ''
     cd src
