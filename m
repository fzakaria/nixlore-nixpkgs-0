From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zeekstd: build only zeekstd_cli package
Date: Tue, 10 Nov 2026 15:57:24 +0000
Message-ID: <586200.patch.a823c60cf15e@nixpkgs.nixlore.dev>
In-Reply-To: <586200@nixpkgs.nixlore.dev>
References: <586200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586200/commits/a823c60cf15efcb40fbbb3e8182bcc93f5ce7500
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not specified, the fuzz targets are built as well
---
 pkgs/by-name/ze/zeekstd/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index f504ceb60cb8..b6777ccda3a8 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -21,6 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-fyqgPFTEyuEj+FZlIwqgfseefbCmAlxzUkoV+QU5S+s=";
+  cargoBuildFlags = [ "--package zeekstd_cli" ];
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ zstd ];
