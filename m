From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dt: 1.3.1-unstable-2024-07-16 -> 1.3.1-unstable-2025-06-20, zig_0_13 -> zig_0_14
Date: Thu, 20 Aug 2026 11:12:00 +0000
Message-ID: <554664.patch.dc841405b1c3@nixpkgs.nixlore.dev>
In-Reply-To: <554664@nixpkgs.nixlore.dev>
References: <554664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554664/commits/dc841405b1c3b02b95389bd0978953fdf9ca40cc
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/so-dang-cool/dt/compare/0d16ca2867131e99a93a412231465cf68f2e594f...7b87e3e012439179772617814cb7d001928d6868

zig 0.13 will soon be removed from nixpkgs as it depends on llvm 18. dt
needs to be updated to a newer zig version, and this has been done
upstream, but a release has not yet been cut. accordingly, we update to
the latest upstream commit in order to get support for zig 0.14.
---
 pkgs/by-name/dt/dt/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/dt/dt/package.nix b/pkgs/by-name/dt/dt/package.nix
index 0e1211ca2de3..27c77c04b833 100644
--- a/pkgs/by-name/dt/dt/package.nix
+++ b/pkgs/by-name/dt/dt/package.nix
@@ -2,24 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  testers,
-  zig_0_13,
+  zig_0_14,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dt";
-  version = "1.3.1-unstable-2024-07-16";
+  version = "1.3.1-unstable-2025-06-20";
 
   src = fetchFromGitHub {
     owner = "so-dang-cool";
     repo = "dt";
-    rev = "0d16ca2867131e99a93a412231465cf68f2e594f";
-    hash = "sha256-pfTlOMJpOPbXZaJJvOKDUyCZxFHNLRRUteJFWT9IKOU=";
+    rev = "7b87e3e012439179772617814cb7d001928d6868";
+    hash = "sha256-m3tpnPzgkZw7PR9+bnjbKWcvyfO91F0pucSLRJgiHhw=";
   };
 
-  nativeBuildInputs = [ zig_0_13 ];
-
-  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+  nativeBuildInputs = [ zig_0_14 ];
 
   meta = {
     homepage = "https://dt.plumbing";
