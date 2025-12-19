From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pkgsStatic.onetbb: mark unsupported
Date: Fri, 19 Dec 2025 07:28:06 +0000
Message-ID: <472293.patch.80fcaec6f5c9@nixpkgs.nixlore.dev>
In-Reply-To: <472293@nixpkgs.nixlore.dev>
References: <472293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472293/commits/80fcaec6f5c9e34a1e1ac37f05108d0bef9dc28a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 71dc2e7df310d90a3c738e423fdfc13b710a8d67)
---
 pkgs/by-name/on/onetbb/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index f820dc7a80ac..927489863a7d 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -100,6 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
       performance of multi-core processors.
     '';
     platforms = lib.platforms.all;
+    # oneTBB does not support static builds
+    # "You are building oneTBB as a static library. This is highly discouraged and such configuration is not supported. Consider building a dynamic library to avoid unforeseen issues."
+    # https://github.com/uxlfoundation/oneTBB/blob/db7891a246cafbb90719c3dee497d96889ca692b/CMakeLists.txt#L160
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
     maintainers = with lib.maintainers; [
       silvanshade
       thoughtpolice
