From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] pkgsStatic: only force musl if trying to use static glibc
Date: Sat, 19 Jul 2025 22:01:55 +0000
Message-ID: <426772.patch.9f9bd9ec1245@nixpkgs.nixlore.dev>
In-Reply-To: <426772@nixpkgs.nixlore.dev>
References: <426772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426772/commits/9f9bd9ec1245443dcd2dcea7d74ab7f570e63883
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only glibc with a quirk that makes it bad at static linking. mlibc,
LLVM libc, and others are just fine with static linking.
---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index b37311b8f0e3..4b9e5a02b157 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -318,7 +318,7 @@ let
       crossSystem = {
         isStatic = true;
         config = lib.systems.parse.tripleFromSystem (
-          if stdenv.hostPlatform.isLinux then
+          if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
             makeMuslParsedPlatform stdenv.hostPlatform.parsed
           else
             stdenv.hostPlatform.parsed
