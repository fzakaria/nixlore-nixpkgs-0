From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] gcc: force rebuild on x86_64-linux
Date: Sat, 07 Nov 2026 14:46:57 +0000
Message-ID: <584522.patch.3dfabeed334c@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/3dfabeed334c32bfeb43c22fde48f4fb0a4c186d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log on Hydra is suspicious
https://hydra.nixos.org/build/350473218/step/30
(missing some store paths which "do exist")
and a sanity check even fails:
https://hydra.nixos.org/build/350936953
---
 pkgs/development/compilers/gcc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f2754e477a0e..90549c718010 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -255,6 +255,7 @@ pipe
           exit 1
         fi
       ''
+      + optionalString (stdenv.hostPlatform.system == "x86_64-linux") "# FIXME: temporary force-rebuild"
       # This should kill all the stdinc frameworks that gcc and friends like to
       # insert into default search paths.
       + optionalString hostPlatform.isDarwin ''
