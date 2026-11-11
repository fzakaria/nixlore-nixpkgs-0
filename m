From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workset: fix build with system libgit2
Date: Wed, 11 Nov 2026 18:24:42 +0000
Message-ID: <586840.patch.4aaaaa6df584@nixpkgs.nixlore.dev>
In-Reply-To: <586840@nixpkgs.nixlore.dev>
References: <586840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586840/commits/4aaaaa6df584d942e917d38f34a1ec507c2e1ffd
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workset/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wo/workset/package.nix b/pkgs/by-name/wo/workset/package.nix
index 0b38387cba4d..04563178dcd0 100644
--- a/pkgs/by-name/wo/workset/package.nix
+++ b/pkgs/by-name/wo/workset/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   rustPlatform,
   lib,
+  libgit2,
   versionCheckHook,
   pkg-config,
   nix-update-script,
@@ -23,6 +24,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  buildInputs = [ libgit2 ];
+
   nativeCheckInputs = [ git ];
 
   doInstallCheck = true;
