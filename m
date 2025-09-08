From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.cc-wrapper.supported: update list of aliases
Date: Mon, 08 Sep 2025 03:38:45 +0000
Message-ID: <441108.patch.755e2cbf31a9@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108/commits/755e2cbf31a93c8e73ebd603b204bf1924d6f3a1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty horrible and we should figure out a better way of
doing this…
---
 pkgs/test/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index cf7327c8242d..6e43f0d832a5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -11,13 +11,8 @@ with pkgs;
         let
           pkgSets = lib.pipe pkgNames [
             (filter (lib.hasPrefix "llvmPackages"))
-            (filter (n: n != "rocmPackages.llvm"))
-            # Are throw aliases.
-            (filter (n: n != "llvmPackages_rocm"))
+            # Are aliases.
             (filter (n: n != "llvmPackages_latest"))
-            (filter (n: n != "llvmPackages_6"))
-            (filter (n: n != "llvmPackages_7"))
-            (filter (n: n != "llvmPackages_8"))
             (filter (n: n != "llvmPackages_9"))
             (filter (n: n != "llvmPackages_10"))
             (filter (n: n != "llvmPackages_11"))
@@ -42,6 +37,10 @@ with pkgs;
               (filter (n: n != "gcc6Stdenv"))
               (filter (n: n != "gcc7Stdenv"))
               (filter (n: n != "gcc8Stdenv"))
+              (filter (n: n != "gcc9Stdenv"))
+              (filter (n: n != "gcc10Stdenv"))
+              (filter (n: n != "gcc11Stdenv"))
+              (filter (n: n != "gcc12Stdenv"))
             ]
             ++
               lib.optionals
