From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: Enable __structuredAttrs
Date: Tue, 09 Sep 2025 11:38:03 +0000
Message-ID: <441438.patch.a8e9468fc90c@nixpkgs.nixlore.dev>
In-Reply-To: <441438@nixpkgs.nixlore.dev>
References: <441438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441438/commits/a8e9468fc90c9cc9b1ab1ecfb24474bde30cf76f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So makeFlags values with spaces work correctly (building Nix' boehmgc for POWER).
---
 pkgs/by-name/bo/boehmgc/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/boehmgc/package.nix b/pkgs/by-name/bo/boehmgc/package.nix
index 5755e462fad4..e2efd8d4d3f2 100644
--- a/pkgs/by-name/bo/boehmgc/package.nix
+++ b/pkgs/by-name/bo/boehmgc/package.nix
@@ -37,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   separateDebugInfo = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.libc != "musl";
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
   ];
