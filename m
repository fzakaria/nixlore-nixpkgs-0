From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanban: fix build with system sqlite
Date: Tue, 10 Nov 2026 14:54:56 +0000
Message-ID: <586164.patch.55d230e2d41b@nixpkgs.nixlore.dev>
In-Reply-To: <586164@nixpkgs.nixlore.dev>
References: <586164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586164/commits/55d230e2d41bd56d4c1e6c0734965f0f7809120d
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanban/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ka/kanban/package.nix b/pkgs/by-name/ka/kanban/package.nix
index 87fc2e70afa3..715479eac2c5 100644
--- a/pkgs/by-name/ka/kanban/package.nix
+++ b/pkgs/by-name/ka/kanban/package.nix
@@ -2,6 +2,8 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  pkg-config,
+  sqlite,
   nix-update-script,
 }:
 
@@ -16,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-g9gpnYLuK7sIJ6HFz5aG9LcsHvb1NLuSRCz4+XwRwIc=";
   };
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ sqlite ];
+
   env.GIT_COMMIT_HASH = finalAttrs.src.rev;
 
   cargoHash = "sha256-hiVIgX/GNGsXoCrDECnML0EDCTHu9zKaGFduwT/20uY=";
