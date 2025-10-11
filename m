From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jj-pre-push: remove uv patch
Date: Sat, 11 Oct 2025 06:33:28 +0000
Message-ID: <450911.patch.46e42dc7ee38@nixpkgs.nixlore.dev>
In-Reply-To: <450911@nixpkgs.nixlore.dev>
References: <450911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450911/commits/46e42dc7ee38554d2f4047c4ae7108a2c7ab1a4b
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-pre-push/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/jj/jj-pre-push/package.nix b/pkgs/by-name/jj/jj-pre-push/package.nix
index 1216e64477a3..1d100e6b46a3 100644
--- a/pkgs/by-name/jj/jj-pre-push/package.nix
+++ b/pkgs/by-name/jj/jj-pre-push/package.nix
@@ -17,15 +17,6 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-SdGnhHk8MelX6hqKQmZnQYXBJ5VpjPBe+PWUxaGsxC4=";
   };
 
-  patches = [
-    # https://github.com/acarapetis/jj-pre-push/pull/2
-    (fetchpatch2 {
-      name = "uv-build.patch";
-      url = "https://github.com/Prince213/jj-pre-push/commit/aa2d917ec9560318178fbc1040281228db7b7ec1.patch?full_index=1";
-      hash = "sha256-uNqOO0yVHShcXxYMPFcPCDM5YlL4IcmpUAfClmDlJ4Q=";
-    })
-  ];
-
   build-system = [
     python3Packages.uv-build
   ];
