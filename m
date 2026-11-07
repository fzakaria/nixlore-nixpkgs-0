From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] radicle-ci-broker: fix build
Date: Sat, 07 Nov 2026 15:32:38 +0000
Message-ID: <584537.patch.db48dd445e52@nixpkgs.nixlore.dev>
In-Reply-To: <584537@nixpkgs.nixlore.dev>
References: <584537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584537/commits/db48dd445e527c8731dcf02d78098a03b51ed6dc
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-ci-broker/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-ci-broker/package.nix b/pkgs/by-name/ra/radicle-ci-broker/package.nix
index cfde3d844912..04b53e7649e5 100644
--- a/pkgs/by-name/ra/radicle-ci-broker/package.nix
+++ b/pkgs/by-name/ra/radicle-ci-broker/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromRadicle,
+  pkg-config,
+  libgit2,
   stdenv,
   jq,
   gitMinimal,
@@ -40,6 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '"PATH": "/bin"' ""
   '';
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   preCheck = ''
     export SUBPLOT_DIR="$PWD/target/${stdenv.hostPlatform.rust.rustcTarget}/$cargoBuildType"
 
