From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.ffmpeg-progress-yield: add version check
Date: Mon, 17 Nov 2025 22:19:53 +0000
Message-ID: <462716.patch.563f8d297825@nixpkgs.nixlore.dev>
In-Reply-To: <462716@nixpkgs.nixlore.dev>
References: <462716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462716/commits/563f8d297825c3ebed70d636df0516f006c29071
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ffmpeg-progress-yield/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
index d7801bbb8ef0..9524059c7784 100644
--- a/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
+++ b/pkgs/development/python-modules/ffmpeg-progress-yield/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   ffmpeg,
   procps,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -48,6 +49,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ffmpeg_progress_yield" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Run an ffmpeg command with progress";
     mainProgram = "ffmpeg-progress-yield";
