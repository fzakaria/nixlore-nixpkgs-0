From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] wl-vapi-gen: drop
Date: Fri, 18 Sep 2026 15:46:29 +0000
Message-ID: <564635.patch.9f1b6ebe26de@nixpkgs.nixlore.dev>
In-Reply-To: <564635@nixpkgs.nixlore.dev>
References: <564635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564635/commits/9f1b6ebe26de95baa21e4d664840341ef54b7420
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-vapi-gen/package.nix | 41 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 41 deletions(-)
 delete mode 100644 pkgs/by-name/wl/wl-vapi-gen/package.nix

diff --git a/pkgs/by-name/wl/wl-vapi-gen/package.nix b/pkgs/by-name/wl/wl-vapi-gen/package.nix
deleted file mode 100644
index a9074257bdd0..000000000000
--- a/pkgs/by-name/wl/wl-vapi-gen/package.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromCodeberg,
-  meson,
-  ninja,
-  python3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "wl-vapi-gen";
-  version = "1.1.0";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromCodeberg {
-    owner = "kotontrion";
-    repo = "wl-vapi-gen";
-    tag = finalAttrs.version;
-    hash = "sha256-Wi6zDrabUjIXJuxRJ9oHYfKF1ULkim/5kHGb+pl0oc4=";
-  };
-
-  postPatch = ''
-    patchShebangs wl-vapi-gen.py
-  '';
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    python3
-  ];
-
-  meta = {
-    description = "Generate vala bindings for wayland protocols";
-    homepage = "https://codeberg.org/kotontrion/wl-vapi-gen";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.PerchunPak ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 059957eb4015..c2cdc39e74cd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2867,6 +2867,7 @@ mapAliases {
   winhelpcgi = throw "'winhelpcgi' has been removed as it was unmaintained upstream and broken with GCC 14"; # Added 2025-06-14
   wireshark-qt = warnAlias "'wireshark-qt' has been renamed to/replaced by 'wireshark'" wireshark; # Added 2026-01-23
   wkhtmltopdf-bin = throw "'wkhtmltopdf-bin' has been renamed to/replaced by 'wkhtmltopdf'"; # Converted to throw 2025-10-27
+  wl-vapi-gen = throw "'wl-vapi-gen' has been removed because its main and only consumer (astal) has been also removed"; # Added 2026-10-03
   wlroots_0_17 = throw "'wlroots_0_17' has been removed in favor of newer versions"; # Added 2026-03-07
   wlroots_0_18 = throw "'wlroots_0_18' has been removed in favor of newer versions"; # Added 2026-05-13
   wlx-overlay-s = throw "'wlx-overlay-s' and 'wayvr-dashboard' have been merged into a single application. Please switch to 'wayvr'"; # Added 2026-01-09
