From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] llvmPackages_22.llvm: skip empty environment test on darwin
Date: Fri, 17 Apr 2026 12:08:31 +0000
Message-ID: <510867.patch.649e9ad3ebe8@nixpkgs.nixlore.dev>
In-Reply-To: <510867@nixpkgs.nixlore.dev>
References: <510867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510867/commits/649e9ad3ebe8ec50b5d84ea741f34d65baef580c
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98f82554c81a9d65cffd0086f99d358068ae2458)
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index 79bc113d414f..95d4195108fc 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -585,6 +585,10 @@ stdenv.mkDerivation (
       '';
     };
   }
+  // lib.optionalAttrs (stdenv.hostPlatform.isDarwin && lib.versionAtLeast release_version "22") {
+    # https://github.com/NixOS/nixpkgs/pull/487407
+    GTEST_FILTER = "-ProgramEnvTest.TestExecuteEmptyEnvironment";
+  }
   // lib.optionalAttrs enableManpages {
     pname = "llvm-manpages";
 
