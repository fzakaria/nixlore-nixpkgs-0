From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syslinux: split man output
Date: Thu, 22 Jan 2026 12:48:33 +0000
Message-ID: <482668.patch.336cf9347412@nixpkgs.nixlore.dev>
In-Reply-To: <482668@nixpkgs.nixlore.dev>
References: <482668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482668/commits/336cf93474123c381e4be53216d9f7445b1b31b5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syslinux/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sy/syslinux/package.nix b/pkgs/by-name/sy/syslinux/package.nix
index 7ef818dc2283..1d52315c6cfa 100644
--- a/pkgs/by-name/sy/syslinux/package.nix
+++ b/pkgs/by-name/sy/syslinux/package.nix
@@ -122,6 +122,11 @@ stdenv.mkDerivation {
   # Build "x86_64" EFI for x86_64
   ++ lib.optional stdenv.hostPlatform.isx86_64 "efi64";
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   # Some tests require qemu, some others fail in a sandboxed environment
   doCheck = false;
 
