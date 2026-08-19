From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigimports: 0.1.0 -> 0.1.0-unstable-2026-07-25, zig_0_13 -> zig_0_16
Date: Wed, 19 Aug 2026 23:48:39 +0000
Message-ID: <554522.patch.f6822e217f5a@nixpkgs.nixlore.dev>
In-Reply-To: <554522@nixpkgs.nixlore.dev>
References: <554522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554522/commits/f6822e217f5a9f47538dfce8945cb3ebf0151129
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/tusharsadhwani/zigimports/compare/v0.1.0...bcfbb03a85553638f8a80e6596bdfaa93a0cc266

zig 0.13 will soon be removed from nixpkgs as it depends on llvm 18.
zigimports needs to be updated to a newer zig version, and this has been
done upstream, but a release has not yet been cut. accordingly, we
update to the latest upstream commit in order to get support for zig
0.16.
---
 pkgs/by-name/zi/zigimports/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zi/zigimports/package.nix b/pkgs/by-name/zi/zigimports/package.nix
index 4b8b0d5f0a87..d543c5da279d 100644
--- a/pkgs/by-name/zi/zigimports/package.nix
+++ b/pkgs/by-name/zi/zigimports/package.nix
@@ -2,23 +2,23 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  zig_0_13,
+  zig_0_16,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigimports";
-  version = "0.1.0";
+  version = "0.1.0-unstable-2026-07-25";
 
   src = fetchFromGitHub {
     owner = "tusharsadhwani";
     repo = "zigimports";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2cri+5mhhTQqlkv9db/3CQ3rCMq4yW4drMoRTZBhndE=";
+    rev = "bcfbb03a85553638f8a80e6596bdfaa93a0cc266";
+    hash = "sha256-ARM+pmk0elu+uYnrEdIixq6AS0eyUeqobOAPteER76w=";
   };
 
   nativeBuildInputs = [
-    zig_0_13
+    zig_0_16
   ];
 
   # Remove the system suffix on the program name.
@@ -34,6 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jmbaur ];
     mainProgram = "zigimports";
-    inherit (zig_0_13.meta) platforms;
+    inherit (zig_0_16.meta) platforms;
   };
 })
