From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iozone: add riscv64-linux support
Date: Tue, 13 Oct 2026 10:23:22 +0000
Message-ID: <573553.patch.c5d7affdd6d2@nixpkgs.nixlore.dev>
In-Reply-To: <573553@nixpkgs.nixlore.dev>
References: <573553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573553/commits/c5d7affdd6d2618a2fc3121b6ddb84c7bb83de7e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/iozone/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/io/iozone/package.nix b/pkgs/by-name/io/iozone/package.nix
index 3285519e5a18..510489a16a99 100644
--- a/pkgs/by-name/io/iozone/package.nix
+++ b/pkgs/by-name/io/iozone/package.nix
@@ -15,6 +15,9 @@ let
       "macosx"
     else if stdenv.hostPlatform.system == "aarch64-linux" then
       "linux-arm"
+    # iozone has no riscv64 so use linux
+    else if stdenv.hostPlatform.system == "riscv64-linux" then
+      "linux"
     else
       throw "Platform ${stdenv.hostPlatform.system} not yet supported.";
 in
@@ -70,6 +73,7 @@ stdenv.mkDerivation rec {
       "i686-linux"
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [
       Baughn
