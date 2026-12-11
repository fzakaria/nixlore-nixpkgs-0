From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jigasi: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:56:54 +0000
Message-ID: <600718.patch.45899a77c1b9@nixpkgs.nixlore.dev>
In-Reply-To: <600718@nixpkgs.nixlore.dev>
References: <600718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600718/commits/45899a77c1b9727a38e0857e741a263cd620c119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jigasi/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ji/jigasi/package.nix b/pkgs/by-name/ji/jigasi/package.nix
index 86f8eadab665..09fea49e804b 100644
--- a/pkgs/by-name/ji/jigasi/package.nix
+++ b/pkgs/by-name/ji/jigasi/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   dpkg,
+  bashNonInteractive,
   jdk17_headless,
   nixosTests,
 }:
@@ -15,8 +16,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-NlJxfUyUGUqyk8rQAtykZhyAhMapmTvca42HaG1MRJU=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ dpkg ];
 
+  # Shebangs of jigasi.sh, the other scripts and the init script
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase = ''
