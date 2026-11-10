From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noseyparker: fix build with system zstd and sqlite
Date: Tue, 10 Nov 2026 01:58:25 +0000
Message-ID: <585852.patch.b70cbefba898@nixpkgs.nixlore.dev>
In-Reply-To: <585852@nixpkgs.nixlore.dev>
References: <585852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585852/commits/b70cbefba898532cd0bee1dffb22d6a31b7ea181
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noseyparker/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
index 38de3cf08588..462b1c8988dd 100644
--- a/pkgs/by-name/no/noseyparker/package.nix
+++ b/pkgs/by-name/no/noseyparker/package.nix
@@ -8,6 +8,8 @@
   vectorscan,
   openssl,
   pkg-config,
+  sqlite,
+  zstd,
   installShellFiles,
   versionCheckHook,
 }:
@@ -61,6 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     boost
     vectorscan
     openssl
+    sqlite
+    zstd
   ];
 
   env.OPENSSL_NO_VENDOR = 1;
