From: "Pavel Borzenkov" <pavel@borzenkov.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gops: add updateScript
Date: Fri, 03 Jul 2026 07:26:11 +0000
Message-ID: <538049.patch.064567807704@nixpkgs.nixlore.dev>
In-Reply-To: <538049@nixpkgs.nixlore.dev>
References: <538049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538049/commits/064567807704d5c993557a96af5be2af7b68c0ac
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gops/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/go/gops/package.nix b/pkgs/by-name/go/gops/package.nix
index f31ffcb11fec..b29fa94f88c3 100644
--- a/pkgs/by-name/go/gops/package.nix
+++ b/pkgs/by-name/go/gops/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
   writableTmpDirAsHomeHook,
   installShellFiles,
 }:
@@ -20,6 +21,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-mumni9LEUhnJz6RYp1MjjFQd9iXe7V0RjXR+S266WaE=";
 
+  passthru.updateScript = nix-update-script { };
+
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   nativeBuildInputs = [ installShellFiles ];
