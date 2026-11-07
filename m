From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjph: fix cmake INTERFACE_INCLUDE_DIRECTORIES
Date: Sat, 07 Nov 2026 04:04:37 +0000
Message-ID: <584261.patch.104f3e0357ab@nixpkgs.nixlore.dev>
In-Reply-To: <584261@nixpkgs.nixlore.dev>
References: <584261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584261/commits/104f3e0357ab071f599f1efc3203b59d8ab219e1
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It uses the `_IMPORT_PREFIX` which is `$out`, but `include/` is only in
`$dev`, to downstream dependencies fail to find the headers. So patch to
fix.

There is probably a better solution to this by fixing upstream’s cmake
config, but this is easy enough.
---
 pkgs/by-name/op/openjph/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openjph/package.nix b/pkgs/by-name/op/openjph/package.nix
index ca3f8b92b76b..59e7f28e0e5c 100644
--- a/pkgs/by-name/op/openjph/package.nix
+++ b/pkgs/by-name/op/openjph/package.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/openjph/openjph-targets*.cmake \
+      --replace 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' "INTERFACE_INCLUDE_DIRECTORIES \"$dev/include\""
+  '';
+
   passthru = {
     tests.pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script { };
