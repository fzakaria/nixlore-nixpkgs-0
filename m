From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _3proxy: build with pcre2
Date: Fri, 16 Oct 2026 16:03:00 +0000
Message-ID: <574891.patch.1476430e81d4@nixpkgs.nixlore.dev>
In-Reply-To: <574891@nixpkgs.nixlore.dev>
References: <574891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574891/commits/1476430e81d499f7608c8c30fd410ad792799ecf
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_3proxy/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/_3/_3proxy/package.nix b/pkgs/by-name/_3/_3proxy/package.nix
index 85a86b6a10e5..21f4e491f759 100644
--- a/pkgs/by-name/_3/_3proxy/package.nix
+++ b/pkgs/by-name/_3/_3proxy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  pcre2,
   nixosTests,
 }:
 
@@ -16,6 +17,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-hLxafFU6nJ3I3NT3R24LPD7PBmQ1IZEbrVqvfmMZHIM=";
   };
 
+  buildInputs = [ pcre2 ];
+
   # They use 'install -s', that calls the native strip instead of the cross.
   # Don't strip binary on install, we strip it on fixup phase anyway.
   postPatch = ''
