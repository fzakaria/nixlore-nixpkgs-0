From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qemu: disable debug info on aarch64-linux"
Date: Tue, 16 Sep 2025 20:18:50 +0000
Message-ID: <443557.patch.ffacd242d6cf@nixpkgs.nixlore.dev>
In-Reply-To: <443557@nixpkgs.nixlore.dev>
References: <443557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443557/commits/ffacd242d6cff96796176370953bde9ea079248d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug output is now 1.8 GiB, and in the meantime Hydra's output
limit has grown, so this is no longer even approaching the limit.

This reverts commit c3131d5c325c892aa900a5c3485a9f63b3acaa97.
---
 pkgs/applications/virtualization/qemu/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 7c78704ef8c6..bbdf7f6515ef 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -261,8 +261,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontAddStaticConfigureFlags = true;
 
   outputs = [ "out" ] ++ lib.optional enableDocs "doc" ++ lib.optional guestAgentSupport "ga";
-  # On aarch64-linux we would shoot over the Hydra's 2G output limit.
-  separateDebugInfo = !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux);
+  separateDebugInfo = true;
 
   patches = [
     ./fix-qemu-ga.patch
