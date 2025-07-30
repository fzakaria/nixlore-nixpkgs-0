From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: add gtk3 as a dependency
Date: Wed, 30 Jul 2025 08:50:43 +0000
Message-ID: <429559.patch.c012346cc140@nixpkgs.nixlore.dev>
In-Reply-To: <429559@nixpkgs.nixlore.dev>
References: <429559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429559/commits/c012346cc140f102b50065028c93e5ec3a392c31
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropbox has stopped vendoring Gtk+3, so the Dropbox GUI failed with:

Traceback (most recent call last):
  File "desktop/dropbox/client/ui/linux/uikit.py", line 268, in setup_gtk_gdk
  File "../linux64_dropbox_virtual_env/lib/python3.8/ctypes/__init__.py", line 451
, in LoadLibrary
  File "../linux64_dropbox_virtual_env/lib/python3.8/ctypes/__init__.py", line 373
, in __init__
OSError: libgtk-3.so.0: cannot open shared object file: No such file or directory

Adding gtk3 as a dependency fixes this.
---
 pkgs/applications/networking/dropbox/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 6795540c603c..e2e03f4b8b63 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -80,6 +80,7 @@ buildFHSEnv {
       gcc
       glib
       gnutar
+      gtk3
       libxml2
       libxslt
       procps
