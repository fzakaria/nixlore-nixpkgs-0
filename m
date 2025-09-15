From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pantheon.elementary-session-settings: Allow disabling x11 session
Date: Mon, 15 Sep 2025 14:26:22 +0000
Message-ID: <443176.patch.dab21639eb73@nixpkgs.nixlore.dev>
In-Reply-To: <443176@nixpkgs.nixlore.dev>
References: <443176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443176/commits/dab21639eb73d96a3fe83a30d1807fc7a553f7f1
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in PR 442810, I plan to do this very soon.
---
 .../desktop/elementary-session-settings/default.nix      | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
index b5d0948c9704..cc69765b1ff4 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-session-settings/default.nix
@@ -21,13 +21,15 @@
 }:
 stdenv.mkDerivation rec {
   pname = "elementary-session-settings";
-  version = "8.0.1";
+  # Allow disabling x11 session
+  # nixpkgs-update: no auto update
+  version = "8.0.1-unstable-2025-09-15";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "session-settings";
-    rev = version;
-    sha256 = "sha256-4B7lUjHEa4LdKrmsFCB3iFIsdVd/rgwmtQUAgAj3rXs=";
+    rev = "e708fd49356f145acd926d30683012d9488f0f9d";
+    hash = "sha256-wb9UUrEtwtmqtfNS2YPli99ZeY17UdJFQijTKs8mHn4=";
   };
 
   /*
@@ -59,7 +61,6 @@ stdenv.mkDerivation rec {
     "-Dfallback-session=GNOME"
     "-Ddetect-program-prefixes=true"
     "--sysconfdir=${placeholder "out"}/etc"
-    "-Dwayland=true"
   ];
 
   postInstall = ''
