From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] webkit2-sharp: drop
Date: Wed, 08 Oct 2025 20:46:22 +0000
Message-ID: <450065.patch.5ea873fa2ebd@nixpkgs.nixlore.dev>
In-Reply-To: <450065@nixpkgs.nixlore.dev>
References: <450065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450065/commits/5ea873fa2ebd540aede3cc24cce6a26e5bbdb4a0
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unused and it depends on `webkitgtk_4_0` about to be dropped.
---
 pkgs/by-name/we/webkit2-sharp/package.nix | 57 -----------------------
 1 file changed, 57 deletions(-)
 delete mode 100644 pkgs/by-name/we/webkit2-sharp/package.nix

diff --git a/pkgs/by-name/we/webkit2-sharp/package.nix b/pkgs/by-name/we/webkit2-sharp/package.nix
deleted file mode 100644
index e50da66aa854..000000000000
--- a/pkgs/by-name/we/webkit2-sharp/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  gtk-sharp-3_0,
-  lib,
-  libxslt,
-  mono,
-  pkg-config,
-  webkitgtk_4_0,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "webkit2-sharp";
-  version = "a59fd76dd730432c76b12ee6347ea66567107ab9";
-
-  src = fetchFromGitHub {
-    owner = "hbons";
-    repo = "webkit2-sharp";
-    rev = version;
-    sha256 = "sha256:0a7vx81zvzn2wq4q2mqrxvlps1mqk28lm1gpfndqryxm4iiw28vc";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    libxslt
-    mono
-    pkg-config
-  ];
-
-  buildInputs = [
-    gtk-sharp-3_0
-    webkitgtk_4_0
-  ];
-
-  postPatch = ''
-    # Workaround build failure with WebKitGTK 2.40.0
-    # https://github.com/hbons/webkit2-sharp/issues/6
-    substituteInPlace sources/webkit2-sharp-api.raw --replace \
-      '<field cname="parentInstance" access="public" writeable="false" readable="true" name="ParentInstance" type="GtkContainer*"/>' \
-      '<field cname="parent" access="public" writeable="false" readable="true" name="Parent" type="GtkContainer*"/>'
-  '';
-
-  ac_cv_path_MONODOCER = "no";
-  installFlags = [ "GAPIXMLDIR=/tmp/gapixml" ];
-
-  passthru = {
-    webkitgtk = webkitgtk_4_0;
-  };
-
-  meta = {
-    description = "C# bindings for WebKit 2 with GTK+ 3";
-    homepage = "https://github.com/hbons/webkit2-sharp";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kevincox ];
-  };
-}
