From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/53] ostree-rs-ext: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:30 +0000
Message-ID: <598188.patch.fcfb2a2e8bf4@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/fcfb2a2e8bf41b896274a1d4a249b8b3c14b459a
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/ostree-rs-ext/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/os/ostree-rs-ext/package.nix b/pkgs/by-name/os/ostree-rs-ext/package.nix
index 1e0eb299f688..5ee580af3384 100644
--- a/pkgs/by-name/os/ostree-rs-ext/package.nix
+++ b/pkgs/by-name/os/ostree-rs-ext/package.nix
@@ -13,6 +13,7 @@
   skopeo,
   gnutar,
   ima-evm-utils,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -76,6 +77,8 @@ rustPlatform.buildRustPackage rec {
     }
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--generate-lockfile" ]; };
+
   meta = {
     description = "Rust library with higher level APIs on top of the core ostree API";
     homepage = "https://github.com/ostreedev/ostree-rs-ext";
