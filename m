From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpm: fix version, modernize
Date: Sun, 23 Aug 2026 01:35:54 +0000
Message-ID: <555577.patch.4393fc9f34d1@nixpkgs.nixlore.dev>
In-Reply-To: <555577@nixpkgs.nixlore.dev>
References: <555577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555577/commits/4393fc9f34d1ef5fd57658808d57d54577be94db
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpm/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gp/gpm/package.nix b/pkgs/by-name/gp/gpm/package.nix
index 359b1eb48477..0f3c11f3b5b3 100644
--- a/pkgs/by-name/gp/gpm/package.nix
+++ b/pkgs/by-name/gp/gpm/package.nix
@@ -16,19 +16,18 @@
 
 stdenv.mkDerivation {
   pname = "gpm";
-  version = "unstable-2020-06-17";
+  version = "1.20.7-unstable-2020-06-17";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "telmich";
     repo = "gpm";
     rev = "e82d1a653ca94aa4ed12441424da6ce780b1e530";
-    sha256 = "0ndn6dwc87slvyqp2cnbb02a6hkjwb6zjhs6viysykv06hq7ihy6";
+    hash = "sha256-xsN4MDRgT6993EZD+c3ickKjBFjLMnGx31QfxHgztlk=";
   };
 
-  postPatch = ''
-    substituteInPlace src/prog/gpm-root.y --replace __sigemptyset sigemptyset
-  '';
-
   nativeBuildInputs = [
     automake
     autoconf
@@ -45,7 +44,7 @@ stdenv.mkDerivation {
     (fetchpatch {
       # pull request telmich/gpm#42
       url = "https://github.com/kaction/gpm/commit/217b4fe4c9b62298a4e9a54c1f07e3b52b013a09.patch";
-      sha256 = "1f74h12iph4z1dldbxk9imcq11805c3ai2xhbsqvx8jpjrcfp19q";
+      hash = "sha256-OIXrWJZXor6xXrCLqAYrAIWAWY1p9tVoC5/AG0WA5Lg=";
     })
 
     # Pull fix pending upstream inclusion to fix parallel installation:
@@ -53,7 +52,7 @@ stdenv.mkDerivation {
     (fetchpatch {
       name = "parallel-install.patch";
       url = "https://github.com/telmich/gpm/commit/a88fb82a7afe96e872bb31c554e9ad5888f5a451.patch";
-      sha256 = "0g1jhz9bjw7vqjv922xkhs8xkjxdqh11nj38jj3c8nv5lcil76nx";
+      hash = "sha256-3ZpDI6NlW8SGlGhIGwLErcvZkYazC5G2xPtwudKHMjw=";
     })
   ];
   preConfigure = ''
