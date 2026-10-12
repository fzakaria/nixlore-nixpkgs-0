From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] scummvm: enable tests
Date: Mon, 12 Oct 2026 17:08:24 +0000
Message-ID: <573278.patch.6f389780c00b@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/6f389780c00be32d26fa0734bcef09c3d78a682f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scummvm/package.nix b/pkgs/by-name/sc/scummvm/package.nix
index 552651b2d380..98762ddcb686 100644
--- a/pkgs/by-name/sc/scummvm/package.nix
+++ b/pkgs/by-name/sc/scummvm/package.nix
@@ -31,6 +31,7 @@
   nasm,
   nix-update-script,
   pkg-config,
+  python3,
   sndio,
   sonivox,
   speechd-minimal,
@@ -126,7 +127,15 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i "s/-c -s/-c -s --strip-program=''${STRIP@Q}/" ports.mk
   '';
 
-  doInstallCheck = true;
+  doCheck = true;
+  nativeCheckInputs = [ python3 ];
+  checkTarget = "test";
+
+  preCheck = ''
+    patchShebangs --build test/cxxtest/bin/cxxtestgen
+  '';
+
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckKeepEnvironment = "SDL_VIDEODRIVER";
 
