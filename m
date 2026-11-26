From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpf-linker: use finalAttrs
Date: Thu, 26 Nov 2026 15:29:11 +0000
Message-ID: <593690.patch.b76796f33bab@nixpkgs.nixlore.dev>
In-Reply-To: <593690@nixpkgs.nixlore.dev>
References: <593690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593690/commits/b76796f33bab45027755b82a69cab09dabb4bd20
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpf-linker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bp/bpf-linker/package.nix b/pkgs/by-name/bp/bpf-linker/package.nix
index 9c133b86e326..8f3dff7c1c46 100644
--- a/pkgs/by-name/bp/bpf-linker/package.nix
+++ b/pkgs/by-name/bp/bpf-linker/package.nix
@@ -11,14 +11,14 @@
   zlib,
   libxml2,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bpf-linker";
   version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "aya-rs";
     repo = "bpf-linker";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-7zyOEviraFND2/GdEi0J+BBmn8WgYdpDdwSFixszSUo=";
   };
 
@@ -49,4 +49,4 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
