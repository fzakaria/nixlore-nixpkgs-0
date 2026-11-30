From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciipat: fix version and update script
Date: Mon, 30 Nov 2026 16:58:11 +0000
Message-ID: <595669.patch.96203a2a0a9f@nixpkgs.nixlore.dev>
In-Reply-To: <595669@nixpkgs.nixlore.dev>
References: <595669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595669/commits/96203a2a0a9fd834841b1fe1ac081fd3000f3390
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/as/asciipat/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/as/asciipat/package.nix b/pkgs/by-name/as/asciipat/package.nix
index 22f63921d529..e3686c8dd815 100644
--- a/pkgs/by-name/as/asciipat/package.nix
+++ b/pkgs/by-name/as/asciipat/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "asciipat";
-  version = "1.7-unstable-2022-5-22";
+  version = "1.7-unstable-2022-05-02";
 
   src = fetchFromGitHub {
     owner = "msokalski";
@@ -32,7 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
   ];
 
-  passthru.updateScript = nix-update-script { };
+  # The 1.7 release predates the CMake build
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   __structuredAttrs = true;
   strictDeps = true;
 
