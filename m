From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.itk:_gcc_13_=E2=86=92_gcc_15?=
Date: Sun, 29 Nov 2026 13:02:07 +0000
Message-ID: <595027.patch.bcee7c301e29@nixpkgs.nixlore.dev>
In-Reply-To: <595027@nixpkgs.nixlore.dev>
References: <595027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595027/commits/bcee7c301e296a05c05bc751bd7e813164b9d9ce
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

itk is currently pinned to gcc 13, which is old and end-of-life
upstream. it seems it is pinned because it doesn't built cleanly with
the standard libraries from new versions. we tried unpinning it, but it
seems like that's quite difficult to easily do as some internal
libraries are e.g. unaware of standard versions newer than C++20, which
some of the functionality requires. thus, we're simply taking the easy
solution for now and bumping the pin from gcc 13 to gcc 15, the newest
version which does build cleanly.
---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..9e909d78e0dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8786,7 +8786,7 @@ self: super: with self; {
       enablePython = true;
       enableRtk = false;
       stdenv =
-        if stdenv.cc.isGNU then pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc13Stdenv else stdenv;
+        if stdenv.cc.isGNU then pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc15Stdenv else stdenv;
     }
   );
 
