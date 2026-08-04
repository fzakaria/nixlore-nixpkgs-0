From: "UwU 420" <164377175+uwu-420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-login-manager: fix display reconnect recovery
Date: Tue, 04 Aug 2026 21:25:28 +0000
Message-ID: <549301.patch.edb84b8b5610@nixpkgs.nixlore.dev>
In-Reply-To: <549301@nixpkgs.nixlore.dev>
References: <549301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549301/commits/edb84b8b5610b3d9a71e26b0612f1bebb51e040e
X-GitHub-Login: uwu-420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the Plasma 6.7.4 greeter and wallpaper fixes to the 6.6.6 package so the login screen recovers after all displays temporarily disappear.

Not-cherry-picked-because: master received these fixes through the Plasma 6.7.4 update, while release-26.05 remains on Plasma 6.6.6
Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/kde/plasma/plasma-login-manager/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-login-manager/default.nix b/pkgs/kde/plasma/plasma-login-manager/default.nix
index 964c988368fd..e23635fd30be 100644
--- a/pkgs/kde/plasma/plasma-login-manager/default.nix
+++ b/pkgs/kde/plasma/plasma-login-manager/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  fetchpatch,
   mkKdeDerivation,
   replaceVars,
   kwin,
@@ -14,6 +15,16 @@ mkKdeDerivation {
     ./config-mtime.patch
     ./config-path.patch
 
+    # Fix greeter and wallpaper recovery after display reconnect.
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/plasma-login-manager/-/commit/1c99b3b1f161ca880f8a8154d9258ced26ba7a7a.patch";
+      hash = "sha256-g3L7djHpdH6lECT+Of4RYeBzHRUmXxUjyO6oYwD22I8=";
+    })
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/plasma-login-manager/-/commit/0b4ea53ad4e31a49587199683ba0a6aca21caeea.patch";
+      hash = "sha256-4Ad5g/2z1nOdKTVhYQIpC0ORnMG8VW2xa8v4elbuGRQ=";
+    })
+
     (replaceVars ./kwin-path.patch {
       kwin_wayland = lib.getExe' kwin "kwin_wayland";
       CMAKE_INSTALL_FULL_BINDIR = null;
