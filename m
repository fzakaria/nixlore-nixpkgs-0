From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-nupkg/overrides: fix missing libc++ dependency in SkiaSharp
Date: Wed, 23 Sep 2026 16:39:56 +0000
Message-ID: <566257.patch.87f378c24b3d@nixpkgs.nixlore.dev>
In-Reply-To: <566257@nixpkgs.nixlore.dev>
References: <566257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566257/commits/87f378c24b3d038bbcf6169c7610df677e8f768a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some earlier 3.x versions still don't build because they depend on
libc.musl-x86_64.so.1.

Fixes: #370827
(cherry picked from commit f1c31d6c1d4e93cd403d4131b721816d1b4c3fab)
---
 pkgs/build-support/dotnet/fetch-nupkg/overrides.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
index 3f02ee5c603e..33f3daf1de8f 100644
--- a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
+++ b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
@@ -79,7 +79,10 @@
       lib.optionalAttrs stdenv.hostPlatform.isLinux {
         nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [ autoPatchelfHook ];
 
-        buildInputs = old.buildInputs or [ ] ++ [ fontconfig ];
+        buildInputs =
+          old.buildInputs or [ ]
+          ++ [ fontconfig ]
+          ++ lib.optional (lib.versionAtLeast old.version "4") (lib.getLib stdenv.cc.cc);
 
         preInstall = old.preInstall or "" + ''
           cd runtimes
