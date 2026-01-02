From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pasystray: 0.8.2 -> 0.8.2-unstable-2025-10-04
Date: Fri, 02 Jan 2026 13:24:02 +0000
Message-ID: <476235.patch.51ac138c6800@nixpkgs.nixlore.dev>
In-Reply-To: <476235@nixpkgs.nixlore.dev>
References: <476235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476235/commits/51ac138c6800b2126db97c957472b0244e1808b9
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pasystray/package.nix         | 20 ++++++-------------
 .../pa/pasystray/require-x11-backend.patch    | 19 ++++++++++++++++++
 2 files changed, 25 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/pa/pasystray/require-x11-backend.patch

diff --git a/pkgs/by-name/pa/pasystray/package.nix b/pkgs/by-name/pa/pasystray/package.nix
index 26e344a7d3f5..b5b438879f48 100644
--- a/pkgs/by-name/pa/pasystray/package.nix
+++ b/pkgs/by-name/pa/pasystray/package.nix
@@ -15,30 +15,21 @@
   gsettings-desktop-schemas,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "pasystray";
-  version = "0.8.2";
+  version = "0.8.2-unstable-2025-10-04";
 
   src = fetchFromGitHub {
     owner = "christophgysin";
     repo = "pasystray";
-    rev = version;
-    sha256 = "sha256-QaTQ8yUviJaFEQaQm2vYAUngqHliKe8TDYqfWt1Nx/0=";
+    rev = "5a199dc6958bcaac07a8031eb48b9fad8730bf71";
+    sha256 = "sha256-1vP1ZNvq7raz9te5WK+RPTP09BzF/jAFoeRjsvYXmZo=";
   };
 
   patches = [
-    # Use ayatana-appindicator instead of appindicator
-    # https://github.com/christophgysin/pasystray/issues/98
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/p/pasystray/0.8.1-1/debian/patches/0001-Build-against-ayatana-appindicator.patch";
-      sha256 = "sha256-/HKPqVARfHr/3Vyls6a1n8ejxqW9Ztu4+8KK4jK8MkI=";
-    })
     # Require X11 backend
     # https://github.com/christophgysin/pasystray/issues/90#issuecomment-361881076
-    (fetchpatch {
-      url = "https://sources.debian.org/data/main/p/pasystray/0.8.1-1/debian/patches/0002-Require-X11-backend.patch";
-      sha256 = "sha256-6njC3vqBPWFS1xAsa1katQ4C0KJdVkHAP1MCPiZ6ELM=";
-    })
+    ./require-x11-backend.patch
   ];
 
   nativeBuildInputs = [
@@ -46,6 +37,7 @@ stdenv.mkDerivation rec {
     autoreconfHook
     wrapGAppsHook3
   ];
+
   buildInputs = [
     adwaita-icon-theme
     avahi
diff --git a/pkgs/by-name/pa/pasystray/require-x11-backend.patch b/pkgs/by-name/pa/pasystray/require-x11-backend.patch
new file mode 100644
index 000000000000..bfdfc9bf52f4
--- /dev/null
+++ b/pkgs/by-name/pa/pasystray/require-x11-backend.patch
@@ -0,0 +1,19 @@
+From: Scott Leggett <scott@sl.id.au>
+Date: Mon, 29 Oct 2018 22:40:16 +1100
+Subject: Require X11 backend
+Forwarded: not-needed
+
+---
+ src/pasystray.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+--- a/src/pasystray.c
++++ b/src/pasystray.c
+@@ -38,6 +38,7 @@ static menu_infos_t* mis;
+ 
+ int main(int argc, char *argv[])
+ {
++    gdk_set_allowed_backends ("x11");
+     GOptionEntry* options = get_options();
+     GError *error = NULL;
+     gtk_init_with_args(&argc, &argv, NULL, options, NULL, &error);
