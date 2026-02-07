From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microfetch: 0.4.9 -> 0.4.13
Date: Sat, 07 Feb 2026 08:56:00 +0000
Message-ID: <487885.patch.cab6373519a6@nixpkgs.nixlore.dev>
In-Reply-To: <487885@nixpkgs.nixlore.dev>
References: <487885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487885/commits/cab6373519a65d670308f3f16b0349fd375a4ec1
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/mi/microfetch/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/microfetch/package.nix b/pkgs/by-name/mi/microfetch/package.nix
index fd32855d4f58..8a2ee1cf49ad 100644
--- a/pkgs/by-name/mi/microfetch/package.nix
+++ b/pkgs/by-name/mi/microfetch/package.nix
@@ -1,22 +1,26 @@
 {
   lib,
   rustPlatform,
+  mold,
+  stdenv,
   fetchFromGitHub,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "microfetch";
-  version = "0.4.9";
+  version = "0.4.13";
 
   src = fetchFromGitHub {
     owner = "NotAShelf";
     repo = "microfetch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-F3yRJrOzBzSDLadVTZqOPMaqF+3NSzedi222EawqVWQ=";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-aJ2QuMbUM/beMD8b62AqzTNljQ8RtBNOSvj9nJfRXbA=";
   };
 
-  cargoHash = "sha256-Ewtge3yaegzZM4DgUXSquyJM7xcpmSp6lLmMrfrgy4Y=";
+  cargoHash = "sha256-vGvpjRJr4ez322JWUwboVml22vnRVRlwpZ9W4F5wATA=";
+
+  nativeBuildInputs = lib.optionals stdenv.isLinux [ mold ];
 
   passthru.updateScript = nix-update-script { };
 
