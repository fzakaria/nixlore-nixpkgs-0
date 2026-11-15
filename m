From: "kanarus" <mail@kanarus.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] worker-build: use system zstd & enable __strictAttrs
Date: Sun, 15 Nov 2026 07:18:15 +0000
Message-ID: <588496.patch.70c0b81438e6@nixpkgs.nixlore.dev>
In-Reply-To: <588496@nixpkgs.nixlore.dev>
References: <588496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588496/commits/70c0b81438e6752d4b0e1c24bf7aed38bf4e96ca
X-GitHub-Login: kanarus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worker-build/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/worker-build/package.nix b/pkgs/by-name/wo/worker-build/package.nix
index 5ff849538bae..036c25872aa6 100644
--- a/pkgs/by-name/wo/worker-build/package.nix
+++ b/pkgs/by-name/wo/worker-build/package.nix
@@ -4,13 +4,18 @@
   rustPlatform,
   pkg-config,
   openssl,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "worker-build";
   version = "0.8.7";
+  __structuredAttrs = true;
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    zstd
+  ];
   nativeBuildInputs = [ pkg-config ];
   src = fetchFromGitHub {
     owner = "cloudflare";
