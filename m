From: "Vladislav Glagolev" <glagol15@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocenaudio: fix build error
Date: Fri, 01 May 2026 17:33:40 +0000
Message-ID: <515551.patch.e35ecdab0eaf@nixpkgs.nixlore.dev>
In-Reply-To: <515551@nixpkgs.nixlore.dev>
References: <515551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515551/commits/e35ecdab0eaf96009223919d1755da7503fb5d55
X-GitHub-Login: Himura2la
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocenaudio/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/oc/ocenaudio/package.nix b/pkgs/by-name/oc/ocenaudio/package.nix
index 57e30ec97b92..ed9e08d88f2f 100644
--- a/pkgs/by-name/oc/ocenaudio/package.nix
+++ b/pkgs/by-name/oc/ocenaudio/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
   ];
 
+  autoPatchelfIgnoreMissingDeps = [
+    "libqtocenai.so.*"
+    "libqtocencore.so.*"
+  ];
+
   dontBuild = true;
   dontStrip = true;
 
