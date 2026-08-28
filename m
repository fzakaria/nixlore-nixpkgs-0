From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/82] open-vm-tools: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:44 +0000
Message-ID: <557451.patch.bc0eb86a1aa6@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/bc0eb86a1aa62a8a893b3c40595d10be793c25e6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344174037

This package builds fine on the base of this branch, so it's somehow
related to the glibc change, I'm just not understanding how.

Anyways, the issue is that `g_free` is a macro in glib (NOT glibc) and
was expanded in here leading to a syntax error. Removing this line
entirely fixes the issue for us.
---
 pkgs/by-name/op/open-vm-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 5835333ae557..06e87eeeb82c 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -150,6 +150,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace udev/99-vmware-scsi-udev.rules \
       --replace-fail "/bin/sh" "${bash}/bin/sh"
+
+    substituteInPlace lib/rpcChannel/glib_stubs.c \
+      --replace-fail "void g_free(void *p) { free(p); }" ""
   '';
 
   configureFlags = [
