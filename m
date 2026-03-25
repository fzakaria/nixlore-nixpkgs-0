From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezquake: fix build
Date: Wed, 25 Mar 2026 01:12:20 +0000
Message-ID: <503208.patch.48a6c4105f0d@nixpkgs.nixlore.dev>
In-Reply-To: <503208@nixpkgs.nixlore.dev>
References: <503208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503208/commits/48a6c4105f0dd605926574470b2af6be7c9e35d8
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezquake/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ez/ezquake/package.nix b/pkgs/by-name/ez/ezquake/package.nix
index eca7f4f8f39e..d859ac2d70b6 100644
--- a/pkgs/by-name/ez/ezquake/package.nix
+++ b/pkgs/by-name/ez/ezquake/package.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-AJe7ZvF88gKrW6IsTLpYI7RmzetFGZifntHzX7aNcG4=";
   };
 
+  postPatch = ''
+    substituteInPlace src/fs.h \
+      --replace-fail '"unzip.h"' '<minizip/unzip.h>'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
