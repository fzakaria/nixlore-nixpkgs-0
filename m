From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yoinks: init at 0.3.1
Date: Tue, 03 Nov 2026 15:16:34 +0000
Message-ID: <582715.patch.b3c69baf0e45@nixpkgs.nixlore.dev>
In-Reply-To: <582715@nixpkgs.nixlore.dev>
References: <582715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582715/commits/b3c69baf0e45589f33b64e76acc4579944966e4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a62d46f0aef8f49c7ef8f8cc086848e189b11c5c)
---
 pkgs/by-name/yo/yoinks/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/yo/yoinks/package.nix

diff --git a/pkgs/by-name/yo/yoinks/package.nix b/pkgs/by-name/yo/yoinks/package.nix
new file mode 100644
index 000000000000..2bd3fe441067
--- /dev/null
+++ b/pkgs/by-name/yo/yoinks/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+  ffmpeg-headless,
+  yt-dlp,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "yoinks";
+  version = "0.3.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "pablostanley";
+    repo = "yoinks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CxijcAkRSddWo5hA7Wt0w6ouWFQZAxbLUh5gKJtr3P8=";
+  };
+
+  npmDepsHash = "sha256-PhzO6pKzSO+q1GHes3TQ74X0+sEYEhlbvT9MRHg98fg=";
+  nativeBuildInputs = [ ffmpeg-headless ];
+
+  postInstall = ''
+    ln -sf ${lib.getExe ffmpeg-headless} $out/lib/node_modules/yoinks/node_modules/ffmpeg-static/ffmpeg
+    wrapProgram $out/bin/yoinks \
+      --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
+  '';
+
+  env.FFMPEG_BIN = "${lib.getExe ffmpeg-headless}";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Yoink any video from YouTube, X, Instagram, Threads & 1800+ sites — right from your terminal.";
+    homepage = "https://github.com/pablostanley/yoinks";
+    license = lib.licenses.mit;
+    mainProgram = "yoinks";
+    maintainers = [ lib.maintainers.airone01 ];
+  };
+})
