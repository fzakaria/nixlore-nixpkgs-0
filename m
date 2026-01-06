From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cloud-hypervisor: update outdated cargo test flags
Date: Tue, 06 Jan 2026 09:07:47 +0000
Message-ID: <477388.patch.683de594b6ae@nixpkgs.nixlore.dev>
In-Reply-To: <477388@nixpkgs.nixlore.dev>
References: <477388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477388/commits/683de594b6ae707fb7aa8ff2bde881f2ee8d0322
X-GitHub-Login: phip1611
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
