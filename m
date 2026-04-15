From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo: disallow references to bootstrap cargo, rustc
Date: Wed, 15 Apr 2026 05:03:45 +0000
Message-ID: <510169.patch.126bd3b578fd@nixpkgs.nixlore.dev>
In-Reply-To: <510169@nixpkgs.nixlore.dev>
References: <510169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510169/commits/126bd3b578fdeedd9af7887e028dfdfbf4a223dd
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo recently accidentally gained a runtime dependency on
cargo-bootstrap, we don't want to let that happen again.
---
 pkgs/development/compilers/rust/cargo.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
index 87903ed443d5..3fb4f948a223 100644
--- a/pkgs/development/compilers/rust/cargo.nix
+++ b/pkgs/development/compilers/rust/cargo.nix
@@ -109,6 +109,13 @@ rustPlatform.buildRustPackage.override
       runHook postInstallCheck
     '';
 
+    # Make sure our build rustc/cargo never make it into our runtime closure
+    disallowedReferences = [
+      rustPlatform.rust.cargo
+      rustPlatform.rust.rustc
+      rustPlatform.rust.rustc.unwrapped
+    ];
+
     meta = {
       homepage = "https://crates.io";
       description = "Downloads your Rust project's dependencies and builds your project";
