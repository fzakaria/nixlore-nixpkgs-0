From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nerd-font-patcher: make `installPhase` extensible
Date: Sun, 16 Aug 2026 19:18:00 +0000
Message-ID: <553409.patch.f6a92f8f6e8d@nixpkgs.nixlore.dev>
In-Reply-To: <553409@nixpkgs.nixlore.dev>
References: <553409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553409/commits/f6a92f8f6e8d696f40286353db4e3ebf6a945c96
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nerd-font-patcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/nerd-font-patcher/package.nix b/pkgs/by-name/ne/nerd-font-patcher/package.nix
index 189f8c8ab001..0fc27b25f6c1 100644
--- a/pkgs/by-name/ne/nerd-font-patcher/package.nix
+++ b/pkgs/by-name/ne/nerd-font-patcher/package.nix
@@ -25,10 +25,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   dontBuild = true;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin $out/share $out/lib
     install -Dm755 font-patcher $out/bin/nerd-font-patcher
     cp -ra src/glyphs $out/share/
     cp -ra bin/scripts/{braille,name_parser} $out/lib/
+    runHook postInstall
   '';
 
   meta = {
