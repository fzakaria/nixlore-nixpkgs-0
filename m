From: "J. Ryan Stinnett" <ryan@convolv.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk3: backport upstream MR 9852 to enable Wayland session restore
Date: Mon, 30 Nov 2026 15:24:26 +0000
Message-ID: <595613.patch.f3f6748842d5@nixpkgs.nixlore.dev>
In-Reply-To: <595613@nixpkgs.nixlore.dev>
References: <595613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595613/commits/f3f6748842d569571e2cfc86d8ac180ac26c14c0
X-GitHub-Login: jryans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backports upstream MR 9852 to enable access to Wayland
`xdg-toplevel` for `GdkWindow`s. This enables Firefox 160 (and any other
supporting applications) to restore window placement on restart.
---
 pkgs/by-name/gt/gtk3/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gt/gtk3/package.nix b/pkgs/by-name/gt/gtk3/package.nix
index 21b14d3cc29e..7dfdfbf6bf9b 100644
--- a/pkgs/by-name/gt/gtk3/package.nix
+++ b/pkgs/by-name/gt/gtk3/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   replaceVars,
   fetchurl,
+  fetchpatch2,
   pkg-config,
   gettext,
   docbook-xsl-nons,
@@ -103,6 +104,15 @@ stdenv.mkDerivation (finalAttrs: {
     # See: https://github.com/NixOS/nixpkgs/pull/449689
     # Upstream: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531
     ./patches/3.0-mr5531-backport.patch
+    # Backport of MR 9852 to enable access to Wayland `xdg-toplevel` for
+    # `GdkWindow`s. This enables Firefox 160 (and any other supporting
+    # applications) to restore window placement on restart. While MR 9852 was
+    # merged upstream into gtk-3-24 and will appear in an eventual future
+    # release, backporting allows users to access this feature more quickly.
+    (fetchpatch2 {
+      url = "https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/9852.patch";
+      hash = "sha256-Ibza5B93BvDVBurBKNjojj1VZPPoUQf9U7S0rAgauJw=";
+    })
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # X11 module requires <gio/gdesktopappinfo.h> which is not installed on Darwin
