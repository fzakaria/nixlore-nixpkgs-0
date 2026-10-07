From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-crev: don't use vendored libgit2
Date: Wed, 07 Oct 2026 01:09:01 +0000
Message-ID: <571127.patch.75ea4c28423a@nixpkgs.nixlore.dev>
In-Reply-To: <571127@nixpkgs.nixlore.dev>
References: <571127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571127/commits/75ea4c28423a165a2856cbcea4aff01d5cab9182
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-crev/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-crev/package.nix b/pkgs/by-name/ca/cargo-crev/package.nix
index f22bd825cc20..2ce3a989ec3d 100644
--- a/pkgs/by-name/ca/cargo-crev/package.nix
+++ b/pkgs/by-name/ca/cargo-crev/package.nix
@@ -6,6 +6,7 @@
   perl,
   pkg-config,
   curl,
+  libgit2,
   libiconv,
   openssl,
   gitMinimal,
@@ -24,6 +25,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-CYvvwgDZ+yAr7kLGEVZLVx7+sZUc5vu85AT5xLJBSbQ=";
 
+  env.LIBGIT2_NO_VENDOR = 1;
+
   preCheck = ''
     export HOME=$(mktemp -d)
     git config --global user.name "Nixpkgs Test"
@@ -36,6 +39,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
