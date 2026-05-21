From: "Georgy Charkseliani" <giordano2407@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unity-test: fix non-deterministic Darwin build
Date: Thu, 21 May 2026 18:52:10 +0000
Message-ID: <522752.patch.9a87240c4ff5@nixpkgs.nixlore.dev>
In-Reply-To: <522752@nixpkgs.nixlore.dev>
References: <522752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522752/commits/9a87240c4ff5c1028bf7cb4c6866678d013711d6
X-GitHub-Login: ultrasaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use LLVM archive tools on Darwin so libunity.a does not include non-deterministic archive metadata.

Assisted-by: OpenCode (openai/gpt-5.5)
---
 pkgs/by-name/un/unity-test/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/un/unity-test/package.nix b/pkgs/by-name/un/unity-test/package.nix
index b8b671441320..e1fb2119249b 100644
--- a/pkgs/by-name/un/unity-test/package.nix
+++ b/pkgs/by-name/un/unity-test/package.nix
@@ -71,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    AR = "llvm-ar";
+    RANLIB = "llvm-ranlib";
+  };
+
   # For the helper shebangs
   buildInputs = [
     python3
