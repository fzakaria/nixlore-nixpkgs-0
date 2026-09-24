From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtksourceview4: prevent Xvfb reset during tests
Date: Thu, 24 Sep 2026 20:21:33 +0000
Message-ID: <566623.patch.de1a5391a030@nixpkgs.nixlore.dev>
In-Reply-To: <566623@nixpkgs.nixlore.dev>
References: <566623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566623/commits/de1a5391a030962f8ecb1016fe3d86f4d8401b49
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GTKSourceView 4 Meson suite starts separate GTK clients on one Xvfb display. A pre-fix CI build failed when test-search-context could not open display :99. A 1,000-client reconnect probe at the same nixpkgs pin observed five failed opens with the default Xvfb behavior and none with -noreset.

Keep the display from resetting between clients while preserving the full test suite.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/libraries/gtksourceview/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtksourceview/4.x.nix b/pkgs/development/libraries/gtksourceview/4.x.nix
index 74c2c68efada..1193e781f6d3 100644
--- a/pkgs/development/libraries/gtksourceview/4.x.nix
+++ b/pkgs/development/libraries/gtksourceview/4.x.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preCheck
 
     XDG_DATA_DIRS="$XDG_DATA_DIRS:${shared-mime-info}/share" \
-    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+    xvfb-run -s '-noreset -screen 0 800x600x24' dbus-run-session \
       --config-file=${dbus}/share/dbus-1/session.conf \
       meson test --no-rebuild --print-errorlogs
 
