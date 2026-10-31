From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] croc: bump to v10.4.13
Date: Sat, 31 Oct 2026 14:49:33 +0000
Message-ID: <581426.patch.5786003f7e44@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/5786003f7e44aed6297edc2c6176dfca9e9b611e
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
(cherry picked from commit db275fd72a637f314107b0f871e9a8241ec14f73)
---
 nixos/tests/croc.nix                      | 2 +-
 pkgs/by-name/cr/croc/package.nix          | 4 ++--
 pkgs/by-name/cr/croc/test-local-relay.nix | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index 571a64f736ba..bb5d5d6635e4 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -45,7 +45,7 @@ in
     sender.execute("echo Hello World > testfile01.txt")
     sender.execute("echo Hello Earth > testfile02.txt")
     sender.execute(
-        "env CROC_SECRET=topSecret croc --pass ${pass} --relay relay send --no-local testfile01.txt testfile02.txt >&2 &"
+        "env CROC_SECRET=topSecret croc --pass ${pass} --relay relay send testfile01.txt testfile02.txt >&2 &"
     )
 
     # receive the testfiles and check them
diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index 24bcc1e1fcaa..d10752e52d65 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "croc";
-  version = "10.4.12";
+  version = "10.4.13";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ThMwPbQcxRBVvL/jxTluBc4gKbEIl1Wm69c/3r976s0=";
+    hash = "sha256-XhudK0wFk2VFYmd1ihW4SjJ4nzwNxOp9pTNUWJUg+AU=";
   };
 
   vendorHash = "sha256-rwGunSDIgetBsk97LxQz0WHpzMDMMESHC1OhBWRuVjI=";
diff --git a/pkgs/by-name/cr/croc/test-local-relay.nix b/pkgs/by-name/cr/croc/test-local-relay.nix
index a9d0b36455db..f0a66fcaba82 100644
--- a/pkgs/by-name/cr/croc/test-local-relay.nix
+++ b/pkgs/by-name/cr/croc/test-local-relay.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
 
     # start sender in background
     MSG="See you later, alligator!"
-    croc --relay localhost:11111 send --no-local --code correct-horse-battery-staple --text "$MSG" &
+    croc --relay localhost:11111 send --code correct-horse-battery-staple --text "$MSG" &
 
     # wait for things to settle
     sleep 1
