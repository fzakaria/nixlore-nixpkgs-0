From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openlierox: add versionCheckHook
Date: Sun, 29 Nov 2026 15:55:18 +0000
Message-ID: <595094.patch.950b6abd5dea@nixpkgs.nixlore.dev>
In-Reply-To: <595094@nixpkgs.nixlore.dev>
References: <595094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595094/commits/950b6abd5dea6d107547254ab03fc263a3af9d1f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/openlierox/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/op/openlierox/package.nix b/pkgs/by-name/op/openlierox/package.nix
index 44fab78f7619..a7fe81810ed8 100644
--- a/pkgs/by-name/op/openlierox/package.nix
+++ b/pkgs/by-name/op/openlierox/package.nix
@@ -15,6 +15,7 @@
   openal,
   SDL2,
   SDL2_image,
+  versionCheckHook,
   yaml-cpp,
   zlib,
   nix-update-script,
@@ -90,6 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   # upstream also publishes many pre-releases
   passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
