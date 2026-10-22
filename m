From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver_6: 6.5.0 -> 6.5.1
Date: Thu, 22 Oct 2026 19:59:00 +0000
Message-ID: <577515.patch.15570469944b@nixpkgs.nixlore.dev>
In-Reply-To: <577515@nixpkgs.nixlore.dev>
References: <577515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577515/commits/15570469944bb9d3df724c4fe1114ddc5be1b0bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some security fixes are included; details inside:
https://gitlab.nic.cz/knot/knot-resolver/-/releases/v6.5.1

(cherry picked from commit de2f3ee81418aaa7435b97843cb7c2921633f387)
---
 pkgs/by-name/kn/knot-resolver_6/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index a61bc23d5de0..434afeebb8f0 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -36,11 +36,11 @@ let
   # TODO: we could cut the `let` short here, but it would de-indent everything.
   unwrapped = stdenv.mkDerivation (finalAttrs: {
     pname = "knot-resolver_6";
-    version = "6.5.0";
+    version = "6.5.1";
 
     src = fetchurl {
       url = "https://knot-resolver.nic.cz/release/knot-resolver-${finalAttrs.version}.tar.xz";
-      hash = "sha256-hFmbv4iezHiSrqvAiHUzVdYzJjVOWZK1Ol7IIwYiTuY=";
+      hash = "sha256-OyoEYmwd+bQkIJYAJbyU4od3dE0xxWetuVgMNxiarpc=";
     };
 
     outputs = [
@@ -52,17 +52,6 @@ let
     patches = [
       # Install-time paths sometimes differ from run-time paths in nixpkgs.
       ./paths.patch
-      # Temporary patches that will be included in further upstream releases.
-      (fetchpatch {
-        name = "logging-level-regression.patch";
-        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/ec5b6d9f1a0defa5f817bf2d1c53a5df2f2a5e99.diff";
-        hash = "sha256-Bde8mIFUjf8aVBFh2TeWZMiw94VGMXkfd1+SvhzhvLo=";
-      })
-      (fetchpatch {
-        name = "musl-build-regression.patch";
-        url = "https://gitlab.nic.cz/knot/knot-resolver/-/commit/8c4bd515a0c0da5fbff85038322a2b9f2d077dfd.diff";
-        hash = "sha256-+fHQ2pmUGTLiCP+OKb5PobFfQ2nwdEGm+IXbSpK35Ik=";
-      })
     ];
 
     # systemd Exec* options are difficult to override in NixOS *if present*, so we drop them.
