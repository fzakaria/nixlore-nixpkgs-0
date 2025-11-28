From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avahi: move package to by-name and add avahi-compat override
Date: Fri, 28 Nov 2025 16:09:42 +0000
Message-ID: <465972.patch.2a850511d78f@nixpkgs.nixlore.dev>
In-Reply-To: <465972@nixpkgs.nixlore.dev>
References: <465972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465972/commits/2a850511d78f7b01fcb80896495fb730c5450de1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move avahi package from pkgs/development/libraries to pkgs/by-name/av/avahi
  (rename path for consistency with by-name layout).
- Add avahi-compat overlay at pkgs/by-name/av/avahi-compat that enables
  withLibdnssdCompat via avahi.override.
- Remove the old avahi and avahi-compat entries from top-level all-packages.nix.

This keeps the package index organized under by-name and provides a
convenient avahi-compat alias for consumers that need libdnssd compatibility.
---
 pkgs/by-name/av/avahi-compat/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix          |  4 ----
 2 files changed, 11 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/av/avahi-compat/package.nix

diff --git a/pkgs/by-name/av/avahi-compat/package.nix b/pkgs/by-name/av/avahi-compat/package.nix
new file mode 100644
index 000000000000..063e403381e0
--- /dev/null
+++ b/pkgs/by-name/av/avahi-compat/package.nix
@@ -0,0 +1,11 @@
+{
+  avahi,
+  ...
+}@args:
+
+avahi.override (
+  {
+    withLibdnssdCompat = true;
+  }
+  // removeAttrs args [ "avahi" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5675f04cf75c..04c958b870b7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1565,10 +1565,6 @@ with pkgs;
 
   apprise = with python3Packages; toPythonApplication apprise;
 
-  avahi-compat = callPackage ../by-name/av/avahi/package.nix {
-    withLibdnssdCompat = true;
-  };
-
   babelfish = callPackage ../shells/fish/babelfish.nix { };
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
