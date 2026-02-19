From: "Bakhtiyar Neyman" <bakhtiyarneyman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frigate: set LIBAVFORMAT_VERSION_MAJOR
Date: Thu, 19 Feb 2026 09:26:20 +0000
Message-ID: <492023.patch.2e7ea6966572@nixpkgs.nixlore.dev>
In-Reply-To: <492023@nixpkgs.nixlore.dev>
References: <492023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492023/commits/2e7ea69665722a3c9dc10420d9079c8ef9d65d3b
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate uses this to select appropriate ffmpeg flags for compatibility.

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 nixos/modules/services/video/frigate.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index f8d8f64e55da..82795e50deef 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -699,6 +699,17 @@ in
       environment = {
         CONFIG_FILE = "/run/frigate/frigate.yml";
         HOME = "/var/lib/frigate";
+        # Extract libavformat version in the same way Docker scripts in frigate directory do. This
+        # environment variable changes the flags given to `ffmpeg` improving compatibility.
+        LIBAVFORMAT_VERSION_MAJOR = lib.strings.trim (
+          builtins.readFile (
+            pkgs.runCommandLocal "libavformat-major-version" { } ''
+              ${cfg.settings.ffmpeg.path}/bin/ffmpeg -version 2>&1 \
+                | sed -n 's/.*libavformat[[:space:]]*\([0-9]*\).*/\1/p' \
+                | head -1 > $out
+            ''
+          )
+        );
         PYTHONPATH = cfg.package.pythonPath;
       }
       // optionalAttrs (cfg.vaapiDriver != null) {
