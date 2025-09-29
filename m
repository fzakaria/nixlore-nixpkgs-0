From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mumble: fix build with gcc15
Date: Mon, 29 Sep 2025 12:10:14 +0000
Message-ID: <447159.patch.286d6359dae4@nixpkgs.nixlore.dev>
In-Reply-To: <447159@nixpkgs.nixlore.dev>
References: <447159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447159/commits/286d6359dae47f1627736bcb70e6fd43c56c8504
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR:
https://www.github.com/mumble-voip/mumble/pull/6775
https://github.com/mumble-voip/mumble/commit/f4259722553335d79e9d28948ab7bdb00293a5ec

Fixes build failure with gcc15:
```
In file included from /build/source/build/overlay_gl/CMakeFiles/overlay_gl.dir/Unity/unity_0_c.c:4:
/build/source/overlay_gl/overlay.c:40:23: error: 'bool' cannot be defined via 'typedef'
   40 | typedef unsigned char bool;
      |                       ^~~~
/build/source/overlay_gl/overlay.c:40:23: note: 'bool' is a keyword with '-std=c23' onwards
/build/source/overlay_gl/overlay.c:40:1: warning: useless type name in empty declaration
   40 | typedef unsigned char bool;
      | ^~~~~~~
```
---
 pkgs/applications/networking/mumble/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
index 957313668a15..535c4945e36c 100644
--- a/pkgs/applications/networking/mumble/default.nix
+++ b/pkgs/applications/networking/mumble/default.nix
@@ -161,6 +161,14 @@ let
           url = "https://github.com/mumble-voip/mumble/commit/fbd21bd422367bed19f801bf278562f567cbb8b7.patch";
           sha256 = "sha256-qFhC2j/cOWzAhs+KTccDIdcgFqfr4y4VLjHiK458Ucs=";
         })
+
+        # Fix build with gcc15
+        # https://github.com/mumble-voip/mumble/pull/6775
+        (fetchpatch {
+          name = "mumble-fix-build-with-gcc15.patch";
+          url = "https://github.com/mumble-voip/mumble/commit/f4259722553335d79e9d28948ab7bdb00293a5ec.patch";
+          hash = "sha256-9vrejtyYk448/Z/fHsbGd4pyGJf4IPq7QYNH0kzaY3U=";
+        })
       ];
 
       postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
