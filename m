From: "Benson Chu" <dev@mail.pestctrl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs-replicate: add pkgs.zfs to PATH
Date: Sun, 12 Apr 2026 16:03:00 +0000
Message-ID: <509297.patch.1003d056e557@nixpkgs.nixlore.dev>
In-Reply-To: <509297@nixpkgs.nixlore.dev>
References: <509297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509297/commits/1003d056e557f595f3b8adafba3a3e233d3d01c1
X-GitHub-Login: pestctrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zfs-replicate is written in a tricky way where zfs is invoked both on
the local machine *and* some remote machine, which makes the program
a little tricky to patch.

Instead of patching the program, the problem can be solved by adding
zfs to the path.
---
 pkgs/by-name/zf/zfs-replicate/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zf/zfs-replicate/package.nix b/pkgs/by-name/zf/zfs-replicate/package.nix
index 132a668bf229..780ceb9b6e7c 100644
--- a/pkgs/by-name/zf/zfs-replicate/package.nix
+++ b/pkgs/by-name/zf/zfs-replicate/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   python3Packages,
   fetchFromGitHub,
+  zfs,
   lz4,
 }:
 
@@ -42,6 +43,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pytestCheckHook
   ];
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${lib.makeBinPath [ zfs ]}"
+  ];
+
   doCheck = true;
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
