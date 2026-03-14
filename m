From: "mugiwarix" <mugiwarix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] palera1n: fix checkra1n hashes per platform
Date: Sat, 14 Mar 2026 23:05:42 +0000
Message-ID: <499940.patch.6e6d96e05170@nixpkgs.nixlore.dev>
In-Reply-To: <499940@nixpkgs.nixlore.dev>
References: <499940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499940/commits/6e6d96e0517037afd1462f613343aa9acff9c143
X-GitHub-Login: mugiwarix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Select the fixed-output hash that matches each platform-specific
checkra1n binary.

Assisted-by: Kilo Code (OpenAI GPT-5.6 Sol)
---
 pkgs/by-name/pa/palera1n/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/palera1n/package.nix b/pkgs/by-name/pa/palera1n/package.nix
index 49e52ca53ab4..235623c33e80 100644
--- a/pkgs/by-name/pa/palera1n/package.nix
+++ b/pkgs/by-name/pa/palera1n/package.nix
@@ -24,10 +24,16 @@ let
     i686-linux = "linux-x86";
     armv7l-linux = "linux-armel";
   };
+  checkra1nHashes = {
+    x86_64-linux = "sha256-UxVNh1lM9nxWZZ8kVH8bW7Uzb4TqWMLULyWnst+BqWQ=";
+    aarch64-linux = "sha256-B4BTwR6aMB8Ocbh7a4VObIppyHlyMl3QyQ3u66HDy3A=";
+    i686-linux = "sha256-VV4aIc5QvtMYJtSc7660vZCZhGzSrAx+4M/mSctYiIc=";
+    armv7l-linux = "sha256-FdwkP8Dn7nepxcWBRmd3DQK+NK4Swtdyk9UG0YsTCrI=";
+  };
   checkra1nName = checkra1nNames.${stdenv.hostPlatform.system};
   checkra1n = fetchurl {
     url = "https://assets.checkra.in/downloads/preview/${checkra1nVersion}/checkra1n-${checkra1nName}";
-    sha256 = "sha256-UxVNh1lM9nxWZZ8kVH8bW7Uzb4TqWMLULyWnst+BqWQ=";
+    hash = checkra1nHashes.${stdenv.hostPlatform.system};
   };
   kpf = fetchurl {
     url = "https://web.archive.org/web/20260305175557id_/https://cdn.nickchan.lol/palera1n/artifacts/kpf/iOS15/checkra1n-kpf-pongo";
