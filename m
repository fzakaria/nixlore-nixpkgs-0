From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snapraid: use the smartmontools store path for smartctl
Date: Sun, 06 Sep 2026 19:38:33 +0000
Message-ID: <560654.patch.4fded6d5b53d@nixpkgs.nixlore.dev>
In-Reply-To: <560654@nixpkgs.nixlore.dev>
References: <560654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560654/commits/4fded6d5b53df06b00361c05a67c01ca28778ec6
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure the Linux smartctl path using the option added in SnapRAID 15.0.
The PATH wrapper does not affect SnapRAID's fixed-path tool lookup.

Fixes #556499

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/sn/snapraid/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sn/snapraid/package.nix b/pkgs/by-name/sn/snapraid/package.nix
index 4d38ec53b050..01fadac838d4 100644
--- a/pkgs/by-name/sn/snapraid/package.nix
+++ b/pkgs/by-name/sn/snapraid/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   autoreconfHook,
   smartmontools,
-  makeWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,16 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  nativeBuildInputs = [
-    autoreconfHook
-    makeWrapper
-  ];
+  nativeBuildInputs = [ autoreconfHook ];
 
-  # SMART is only supported on Linux and requires the smartmontools package
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/snapraid \
-     --prefix PATH : ${lib.makeBinPath [ smartmontools ]}
-  '';
+  # SMART is only supported on Linux; smartctl is not discovered through PATH.
+  configureFlags = lib.optionals stdenv.hostPlatform.isLinux [
+    "--with-smartctl=${lib.getExe' smartmontools "smartctl"}"
+  ];
 
   meta = {
     homepage = "http://www.snapraid.it/";
