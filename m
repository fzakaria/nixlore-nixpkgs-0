From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbted: fix build with system libgit2
Date: Tue, 10 Nov 2026 17:52:49 +0000
Message-ID: <586288.patch.f01828972de1@nixpkgs.nixlore.dev>
In-Reply-To: <586288@nixpkgs.nixlore.dev>
References: <586288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586288/commits/f01828972de1cc1d4969a99eb7961fa1c2711bd6
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbted/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/nb/nbted/package.nix b/pkgs/by-name/nb/nbted/package.nix
index 93caf4fa8d13..74e75f2c7f75 100644
--- a/pkgs/by-name/nb/nbted/package.nix
+++ b/pkgs/by-name/nb/nbted/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  libgit2,
   nix-update-script,
 }:
 
@@ -18,6 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-IMF5vc9p/+M/gMrUxOE3eojdATfera5dD62kcJEpzd8=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   env.VERGEN_GIT_SHA = finalAttrs.src.rev;
 
   passthru.updateScript = nix-update-script { };
