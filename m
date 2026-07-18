From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] stdenv: remove redundant cygwin switch
Date: Sat, 18 Jul 2026 21:46:25 +0000
Message-ID: <543332.patch.bbb150a33146@nixpkgs.nixlore.dev>
In-Reply-To: <543332@nixpkgs.nixlore.dev>
References: <543332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543332/commits/bbb150a3314670a6147a72f8485f1200435fdcdf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its already handled by `or stagesNative` condition
---
 pkgs/stdenv/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 5ab72f94b767..8e265d6d3e6b 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -64,10 +64,7 @@ let
       stagesDarwin
     else
       {
-        # switch
         x86_64-solaris = stagesNix;
-        i686-cygwin = stagesNative;
-        x86_64-cygwin = stagesNative;
         x86_64-freebsd = stagesFreeBSD;
       }
       .${localSystem.system} or stagesNative;
