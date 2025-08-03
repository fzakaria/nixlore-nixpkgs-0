From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.perf: remove perl dependency
Date: Sun, 03 Aug 2025 19:48:04 +0000
Message-ID: <430729.patch.9477764afafa@nixpkgs.nixlore.dev>
In-Reply-To: <430729@nixpkgs.nixlore.dev>
References: <430729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430729/commits/9477764afafa572cdae9de5fdadc952a69681a59
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove installed test files, they are unused in nixpkgs.
If anyone actually cares about them, they can be reinstated in their own output.
---
 pkgs/os-specific/linux/kernel/perf/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index d0caa28e1432..7a3f5160bf5f 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -6,7 +6,6 @@
   kernelModuleMakeFlags,
   elfutils,
   python3,
-  perl,
   newt,
   slang,
   asciidoc,
@@ -137,7 +136,6 @@ stdenv.mkDerivation {
     openssl
     numactl
     python3
-    perl
     babeltrace
   ]
   ++ (
@@ -177,7 +175,7 @@ stdenv.mkDerivation {
   doCheck = false; # requires "sparse"
 
   installTargets = [
-    "install"
+    "install-tools" # don't install tests, as those depend on perl
     "install-man"
   ];
 
