From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] cloud-hypervisor: update outdated cargo test flags
Date: Sun, 01 Feb 2026 07:40:52 +0000
Message-ID: <485860.patch.ff110616f79a@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/ff110616f79a722fccd0acf6de4dcf337e788fa7
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v50.0, Cloud Hypervisor unit test "just works" without
restrictions [0]. Also, `--workspace` is no longer needed [1] in
theory, but we need it here to use `--exclude`.

We still need some excludes for certain platforms, tho.

[0] https://github.com/cloud-hypervisor/cloud-hypervisor/pull/7487
[1] https://github.com/cloud-hypervisor/cloud-hypervisor/pull/7525
---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 792bf21da320..d5c66fe672b9 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -32,8 +32,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [
     "--workspace"
-    "--bins"
-    "--lib" # Integration tests require root.
     "--exclude"
     "hypervisor" # /dev/kvm
     "--exclude"
