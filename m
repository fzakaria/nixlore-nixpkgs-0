From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] gnu-efi_3: drop
Date: Tue, 07 Apr 2026 03:44:55 +0000
Message-ID: <507470.patch.c803addbc207@nixpkgs.nixlore.dev>
In-Reply-To: <507470@nixpkgs.nixlore.dev>
References: <507470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507470/commits/c803addbc20732e16cf8e02661a7df28ff8c9fed
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnu-efi_3/package.nix | 20 --------------------
 1 file changed, 20 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnu-efi_3/package.nix

diff --git a/pkgs/by-name/gn/gnu-efi_3/package.nix b/pkgs/by-name/gn/gnu-efi_3/package.nix
deleted file mode 100644
index ad04a677616e..000000000000
--- a/pkgs/by-name/gn/gnu-efi_3/package.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{
-  fetchFromGitHub,
-  gnu-efi,
-  refind,
-}:
-
-gnu-efi.overrideAttrs (
-  finalAttrs: prevAttrs: {
-    version = "3.0.19";
-    src = fetchFromGitHub {
-      owner = "ncroxon";
-      repo = "gnu-efi";
-      rev = finalAttrs.version;
-      hash = "sha256-xtiKglLXm9m4li/8tqbOsyM6ThwGhyu/g4kw5sC4URY=";
-    };
-    passthru.tests = {
-      inherit refind;
-    };
-  }
-)
