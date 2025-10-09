From: "Armel Cloarec" <armel@armelclo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] phosh-mobile-settings: 0.48.0 -> 0.50.0
Date: Thu, 09 Oct 2025 13:30:25 +0000
Message-ID: <450287.patch.6889c709bc61@nixpkgs.nixlore.dev>
In-Reply-To: <450287@nixpkgs.nixlore.dev>
References: <450287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450287/commits/6889c709bc618d78f517a3b523a44dd7e5a08510
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../phosh/phosh-mobile-settings.nix           | 28 +++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
index 1c043619d6ab..0a4d67c3bd6b 100644
--- a/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
+++ b/pkgs/applications/window-managers/phosh/phosh-mobile-settings.nix
@@ -25,6 +25,9 @@
   libportal,
   libportal-gtk4,
   glib,
+  libyaml,
+  mobile-broadband-provider-info,
+  modemmanager,
 }:
 
 let
@@ -36,10 +39,26 @@ let
     rev = "5f9768a2eac29c1ed56f1fbb449a77a3523683b6";
     hash = "sha256-gdgTnxzH8BeYQAsvv++Yq/8wHi7ISk2LTBfU8hk12NM=";
   };
+  # Derived from subprojects/glibcellbroadcast.wrap
+  libcellbroadcast = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "devrtz";
+    repo = "cellbroadcastd";
+    tag = "v0.0.2";
+    hash = "sha256-rs9MoC54sVrs3HK0cbX4msYWA63y+DlDOZ5LboVtW9Y=";
+  };
+  # Derived from subprojects/libcellbroadcast/subprojects/gvdb.wrap
+  gvdb = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME";
+    repo = "gvdb";
+    rev = "4758f6fb7f889e074e13df3f914328f3eecb1fd3";
+    hash = "sha256-4mqoHPlrMPenoGPwDqbtv4/rJ/uq9Skcm82pRvOxNIk=";
+  };
 in
 stdenv.mkDerivation rec {
   pname = "phosh-mobile-settings";
-  version = "0.48.0";
+  version = "0.50.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -47,7 +66,7 @@ stdenv.mkDerivation rec {
     owner = "Phosh";
     repo = "phosh-mobile-settings";
     rev = "v${version}";
-    hash = "sha256-XnXwTjZnPlGNUmqizcIQdJ6SmrQ0dq9jNEhNsmDPzyM=";
+    hash = "sha256-hcq99ilfclZCviFhpQ9mQLcpf7wc+IvlUOb0duQM6fk=";
   };
 
   nativeBuildInputs = [
@@ -75,10 +94,15 @@ stdenv.mkDerivation rec {
     libpulseaudio
     libportal
     libportal-gtk4
+    libyaml
+    mobile-broadband-provider-info
+    modemmanager
   ];
 
   postPatch = ''
     ln -s ${gvc} subprojects/gvc
+    ln -s ${libcellbroadcast} subprojects/libcellbroadcast
+    ln -s ${gvdb} subprojects/gvdb
   '';
 
   postInstall = ''
