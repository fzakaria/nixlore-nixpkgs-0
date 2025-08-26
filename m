From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shader-slang-llvm: init
Date: Tue, 26 Aug 2025 00:54:17 +0000
Message-ID: <436961.patch.850b4798e51a@nixpkgs.nixlore.dev>
In-Reply-To: <436961@nixpkgs.nixlore.dev>
References: <436961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436961/commits/850b4798e51af1a481e813d6ae67e2fd11720c58
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses libllvm instead of the environment's compiler for compiling
shaders to CPU targets.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04521e6c4eab..f35280090bee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9042,6 +9042,8 @@ with pkgs;
 
   sdr-j-fm = libsForQt5.callPackage ../applications/radio/sdr-j-fm { };
 
+  shader-slang-llvm = callPackage ../by-name/sh/shader-slang/package.nix { withLLVM = true; };
+
   sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
 
   sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
