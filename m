From: "chtc" <chtc@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-diffutils: create symlink to diff
Date: Tue, 11 Nov 2025 14:31:47 +0000
Message-ID: <460673.patch.e13e89b0f145@nixpkgs.nixlore.dev>
In-Reply-To: <460673@nixpkgs.nixlore.dev>
References: <460673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460673/commits/e13e89b0f14540b01b1267813d9228e0af574fdf
X-GitHub-Login: notchtc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly useless for this release, but it's still nice.
Future releases will be a multicall binary:
https://github.com/uutils/diffutils/commit/72c7802f0694e44b19832db7f87d9da0c32db5c6
---
 pkgs/by-name/uu/uutils-diffutils/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-diffutils/package.nix b/pkgs/by-name/uu/uutils-diffutils/package.nix
index f5dbfa5d0270..cf21d8d6e8ed 100644
--- a/pkgs/by-name/uu/uutils-diffutils/package.nix
+++ b/pkgs/by-name/uu/uutils-diffutils/package.nix
@@ -25,6 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=ed_diff::tests::test_permutations_empty_lines"
   ];
 
+  postInstall = ''
+    ln -s $out/bin/diffutils $out/bin/diff
+  '';
+
   passthru = {
     updateScript = nix-update-script { };
   };
