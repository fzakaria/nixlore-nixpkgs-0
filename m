From: "picnoir" <picnoir@alternativebit.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitui: add libgit2 buildinput
Date: Thu, 05 Nov 2026 20:03:57 +0000
Message-ID: <583764.patch.838ab2bbe308@nixpkgs.nixlore.dev>
In-Reply-To: <583764@nixpkgs.nixlore.dev>
References: <583764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583764/commits/838ab2bbe30806de04325afbf2933f0873982b9d
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/537108 is now forcing common
system libs.

https://github.com/NixOS/nixpkgs/issues/570939
---
 pkgs/by-name/gi/gitui/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 971625b7b9fc..6b7e68ed32f4 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  libgit2,
   libiconv,
   openssl,
   pkg-config,
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    libgit2
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux xclip
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
