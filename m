From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librelane: add patch for OpenSTA 3 compatibility
Date: Fri, 24 Apr 2026 10:51:27 +0000
Message-ID: <513050.patch.c9db8d831f15@nixpkgs.nixlore.dev>
In-Reply-To: <513050@nixpkgs.nixlore.dev>
References: <513050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513050/commits/c9db8d831f15c2a92f48553c46a72f5dedad99e3
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librelane/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
index b69a4611da90..99e26f946bcd 100644
--- a/pkgs/by-name/li/librelane/package.nix
+++ b/pkgs/by-name/li/librelane/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
 
   # nativeBuildInputs
@@ -33,6 +34,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-JxWuaOBhkjjw4sp7l++QF+0EzGIhPAOaJcKwwmdTg+w=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/librelane/librelane/pull/927.patch";
+      hash = "sha256-zGOQHV0caIJh9YTNM3sFWU7HYIwk1td9On82RUoJ3y8=";
+    })
+  ];
+
   build-system = [
     python3Packages.poetry-core
   ];
