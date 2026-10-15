From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: fix forced system libraries
Date: Thu, 15 Oct 2026 14:01:29 +0000
Message-ID: <574471.patch.d72a4ce6039f@nixpkgs.nixlore.dev>
In-Reply-To: <574471@nixpkgs.nixlore.dev>
References: <574471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574471/commits/d72a4ce6039f5564468b1e3692cb496df50f0094
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index cbd861321beb..981c7a67218a 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -8,6 +8,8 @@
   nix-update-script,
   nixosTests,
   openssl,
+  zstd,
+  sqlite,
   pkg-config,
   rustPlatform,
   stdenv,
@@ -46,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
+    sqlite
   ];
 
   # e2e_pty tests drive an interactive bash (needs readline), run `clear`,
