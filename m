From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.testpath: don't attempt removing binary blobs twice
Date: Wed, 02 Dec 2026 11:33:44 +0000
Message-ID: <596565.patch.971e98c3d907@nixpkgs.nixlore.dev>
In-Reply-To: <596565@nixpkgs.nixlore.dev>
References: <596565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596565/commits/971e98c3d907a6cb4319e59d7a374b9eab4e5f0f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202113344.Nr-N4DqFsC80oW2v8VouU5cAxVRwMDn3HCpFkJXhd2w@z>

---
 pkgs/development/python-modules/testpath/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/testpath/default.nix b/pkgs/development/python-modules/testpath/default.nix
index 887f92f32160..6f4e538a6a75 100644
--- a/pkgs/development/python-modules/testpath/default.nix
+++ b/pkgs/development/python-modules/testpath/default.nix
@@ -23,9 +23,7 @@ buildPythonPackage rec {
 
   # exe are only required when testpath is used on windows
   # https://github.com/jupyter/testpath/blob/de8ca59539eb23b9781e55848b7d2646c8c61df9/testpath/commands.py#L128
-  preBuild = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
-    rm testpath/cli-32.exe testpath/cli-64.exe
-  '';
+  allowBinaryBlobPaths = lib.optionals stdenv.hostPlatform.isWindows [ "testpath/cli-*.exe" ];
 
   preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Work around https://github.com/jupyter/testpath/issues/24
