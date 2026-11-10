From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npc: fix build with system aws-lc
Date: Tue, 10 Nov 2026 17:48:51 +0000
Message-ID: <586284.patch.dd4a6fe1200f@nixpkgs.nixlore.dev>
In-Reply-To: <586284@nixpkgs.nixlore.dev>
References: <586284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586284/commits/dd4a6fe1200f00cdc307d5515b7f3500369b0f54
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
index 15a599502e6e..7793027dab91 100644
--- a/pkgs/by-name/np/npc/package.nix
+++ b/pkgs/by-name/np/npc/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  aws-lc,
   git,
   nix,
   nix-update-script,
@@ -21,6 +23,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AcUet69xxrm8Vnb7vex8kDeGawx6j2vTPzCv6SrsIlM=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
   env = {
     GIT_BIN = lib.getExe git;
     NIX_BIN = lib.getExe nix;
