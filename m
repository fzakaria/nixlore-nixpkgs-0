From: "Ricardo Correia" <someplaceguy@wizy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix build without PulseAudio support
Date: Sun, 07 Jun 2026 22:35:44 +0000
Message-ID: <529290.patch.0d2dde7ad36c@nixpkgs.nixlore.dev>
In-Reply-To: <529290@nixpkgs.nixlore.dev>
References: <529290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529290/commits/0d2dde7ad36c748ecfad6318d29c02c6cee8e7e2
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When pulseSupport is false, nixpkgs omits libpulseaudio from the
Chromium/Electron build inputs. Chromium's Linux defaults still enable
use_pulseaudio, though, while leaving link_pulseaudio false. GN then
generates libpulse_stubs, whose generated source includes
<pulse/pulseaudio.h>, and the build fails because the PulseAudio headers are
not available.

Set both GN flags from pulseSupport so Chromium's feature state matches the
Nix dependency set.

Assisted-by: OpenAI Codex (GPT-5.5)
---
 pkgs/applications/networking/browsers/chromium/common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 3d4138570f74..057fa4d50e4b 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -944,9 +944,9 @@ let
         use_vaapi = false;
         use_v4l2_codec = true;
       }
-      // lib.optionalAttrs pulseSupport {
-        use_pulseaudio = true;
-        link_pulseaudio = true;
+      // {
+        use_pulseaudio = pulseSupport;
+        link_pulseaudio = pulseSupport;
       }
       // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)
       // (extraAttrs.gnFlags or { })
