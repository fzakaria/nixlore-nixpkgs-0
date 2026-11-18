From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] opencomposite: fix updateScript url
Date: Wed, 18 Nov 2026 20:06:39 +0000
Message-ID: <590055.patch.1a923c9f5a95@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/1a923c9f5a9532deb633956950c77b189124a59e
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source is a fetchFromGitLab on gitlab.com, whose src.url is a git URL, so nix-update cannot tell where to look for versions and stops with "Please specify the version". Give nix-update the GitLab API archive URL of the project. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/op/opencomposite/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencomposite/package.nix b/pkgs/by-name/op/opencomposite/package.nix
index 70ad070f8ad6..736da66319a2 100644
--- a/pkgs/by-name/op/opencomposite/package.nix
+++ b/pkgs/by-name/op/opencomposite/package.nix
@@ -54,7 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--url=https://gitlab.com/api/v4/projects/znixian%2FOpenOVR/repository/archive.tar.gz?sha=HEAD"
+    ];
+  };
 
   meta = {
     description = "Reimplementation of OpenVR, translating calls to OpenXR";
