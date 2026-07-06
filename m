From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: apply patch for CVE-2026-58379
Date: Mon, 06 Jul 2026 22:46:48 +0000
Message-ID: <539091.patch.3d3e4aeae809@nixpkgs.nixlore.dev>
In-Reply-To: <539091@nixpkgs.nixlore.dev>
References: <539091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539091/commits/3d3e4aeae8094a82494ab2196d16e154a8a1769f
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/gimp/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 59d035b32d97..cd85edd0b802 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch,
   replaceVars,
   meson,
   ninja,
@@ -117,6 +118,12 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./tests-dbus-conf.patch {
       session_conf = "${dbus.out}/share/dbus-1/session.conf";
     })
+
+    (fetchpatch {
+      name = "fix-cve-2026-58379";
+      url = "https://gitlab.gnome.org/GNOME/gimp/-/commit/b630f167ba7b73b17e7dd6df1fee1623f8324575.patch";
+      hash = "sha256-0QMLfn9h0FtvzqA+Ui+lg5KMBhss1gbHae90SfPGF4c=";
+    })
   ];
 
   nativeBuildInputs = [
