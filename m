From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: fix filebrowser crash on Gnome 49
Date: Sun, 14 Dec 2025 02:56:09 +0000
Message-ID: <470594.patch.9817f541cef4@nixpkgs.nixlore.dev>
In-Reply-To: <470594@nixpkgs.nixlore.dev>
References: <470594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470594/commits/9817f541cef4d5581413aed27875ab5725c8359a
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the gtk3 schema paths aren't present in XDG_DATA_DIRS on
Gnome 49 and thus attempts to open a gtk3 filebrowser will fail,
causing the application to crash. This commit adds the gtk3
gsettings schemas to the XDG_DATA_DIRS env var for the app via the
wrapper script.

Fixes #467783
---
 pkgs/by-name/fr/freecad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c98d0a4cd32d..fa5f347a5ffc 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   fetchpatch,
   fmt,
+  gtk3,
   gts,
   hdf5,
   libGLU,
@@ -142,6 +143,7 @@ freecad-utils.makeCustomizable (
         "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
         "--prefix PATH : ${binPath}"
         "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+        "--prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}"
       ];
 
     postFixup = ''
