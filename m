From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greptimedb: disable stripped release debug info
Date: Sat, 05 Sep 2026 02:11:28 +0000
Message-ID: <560084.patch.c6bdd2851bc9@nixpkgs.nixlore.dev>
In-Reply-To: <560084@nixpkgs.nixlore.dev>
References: <560084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560084/commits/c6bdd2851bc9e9c3752480edcfaac75091e6a400
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greptimedb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/greptimedb/package.nix b/pkgs/by-name/gr/greptimedb/package.nix
index 23399427ba76..da5300275cf8 100644
--- a/pkgs/by-name/gr/greptimedb/package.nix
+++ b/pkgs/by-name/gr/greptimedb/package.nix
@@ -54,6 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   env = {
+    # Installed binaries are stripped during fixup, so delete.
+    CARGO_PROFILE_RELEASE_DEBUG = "false";
+
     # rust-toolchain.toml pins nightly for the crates' feature gates
     RUSTC_BOOTSTRAP = 1;
     PROTOC = lib.getExe' protobuf "protoc";
