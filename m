From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] dotnetCorePackages.dotnet_10.sdk: remove crossgen2/ilc linker hack
Date: Thu, 31 Jul 2025 12:06:24 +0000
Message-ID: <429827.patch.eea4d8d79f36@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/eea4d8d79f36ecfec5fe00b23a47e88f1bda9c99
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3e3e482d0408f38eafecc395c18af769b48832cd)
---
 pkgs/development/compilers/dotnet/stage0.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/stage0.nix b/pkgs/development/compilers/dotnet/stage0.nix
index e4eca4180c39..9e5cd658c0d3 100644
--- a/pkgs/development/compilers/dotnet/stage0.nix
+++ b/pkgs/development/compilers/dotnet/stage0.nix
@@ -92,12 +92,6 @@ let
             "false"
           ];
 
-        # https://github.com/dotnet/source-build/issues/4920
-        ${if stdenv.isLinux && lib.versionAtLeast old.version "10" then "postFixup" else null} = ''
-          find $out \( -name crossgen2 -or -name ilc \) -type f -print0 |
-            xargs -0 patchelf --add-needed libssl.so --add-rpath "${lib.makeLibraryPath [ openssl ]}"
-        '';
-
         passthru =
           old.passthru or { }
           // (
