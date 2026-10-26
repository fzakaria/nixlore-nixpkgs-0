From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] comet-gog: resolve protoc from PATH
Date: Mon, 26 Oct 2026 15:46:41 +0000
Message-ID: <579284.patch.26c97025711c@nixpkgs.nixlore.dev>
In-Reply-To: <579284@nixpkgs.nixlore.dev>
References: <579284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579284/commits/26c97025711ce8f087860260d759dd7a55d74aea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comet-gog/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comet-gog/package.nix b/pkgs/by-name/co/comet-gog/package.nix
index fa83cc27e376..3965c2059584 100644
--- a/pkgs/by-name/co/comet-gog/package.nix
+++ b/pkgs/by-name/co/comet-gog/package.nix
@@ -5,7 +5,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  buildPackages,
+  protobuf,
 
   meson,
   ninja,
@@ -46,8 +46,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .cargo/config.toml
   '';
 
+  # Resolve protoc from PATH
   # TECHNICALLY, we could remove this, but then we'd be using the vendored precompiled protoc binary...
-  env.PROTOC = lib.getExe' buildPackages.protobuf "protoc";
+  env.PROTOC = "protoc";
+
+  nativeBuildInputs = [ protobuf ];
 
   passthru.dummy-service = stdenv.mkDerivation {
     pname = "galaxy-dummy-service";
