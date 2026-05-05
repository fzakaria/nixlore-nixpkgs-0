From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] measureme: fix build with newer Rust
Date: Tue, 05 May 2026 12:02:10 +0000
Message-ID: <516836.patch.2d90fabb677a@nixpkgs.nixlore.dev>
In-Reply-To: <516836@nixpkgs.nixlore.dev>
References: <516836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516836/commits/2d90fabb677a615827524d0b9a10e4535b8d487c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/measureme/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/measureme/package.nix b/pkgs/by-name/me/measureme/package.nix
index cfa1905f5209..f05e4b680a45 100644
--- a/pkgs/by-name/me/measureme/package.nix
+++ b/pkgs/by-name/me/measureme/package.nix
@@ -17,6 +17,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoLock.lockFile = ./Cargo.lock;
 
+  # __cpuid is safe in newer Rust; suppress lint until upstream fixes it
+  env.RUSTFLAGS = "-A unused-unsafe";
+
   postPatch = ''
     ln -s ${./Cargo.lock} Cargo.lock
   '';
