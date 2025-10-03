From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awf: drop
Date: Fri, 03 Oct 2025 20:47:50 +0000
Message-ID: <448332.patch.ba9c67999d7c@nixpkgs.nixlore.dev>
In-Reply-To: <448332@nixpkgs.nixlore.dev>
References: <448332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448332/commits/ba9c67999d7ce0a4c85a5cbf335d27becab80683
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/package.nix | 52 ---------------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/aw/awf/package.nix

diff --git a/pkgs/by-name/aw/awf/package.nix b/pkgs/by-name/aw/awf/package.nix
deleted file mode 100644
index 9423dda218c6..000000000000
--- a/pkgs/by-name/aw/awf/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gtk2,
-  gtk3,
-  pkg-config,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "awf";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "valr";
-    repo = "awf";
-    rev = "v${version}";
-    sha256 = "0jl2kxwpvf2n8974zzyp69mqhsbjnjcqm39y0jvijvjb1iy8iman";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk2
-    gtk3
-  ];
-
-  autoreconfPhase = ''
-    patchShebangs ./autogen.sh
-    ./autogen.sh
-  '';
-
-  meta = with lib; {
-    description = "Widget Factory";
-    longDescription = ''
-      A widget factory is a theme preview application for gtk2 and
-      gtk3. It displays the various widget types provided by gtk2/gtk3
-      in a single window allowing to see the visual effect of the
-      applied theme.
-    '';
-    homepage = "https://github.com/valr/awf";
-    license = licenses.gpl3;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ michalrus ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5b26bca0c40d..9aec1ed62831 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -493,6 +493,7 @@ mapAliases {
   avr-sim = throw "'avr-sim' has been removed as it was broken and unmaintained. Possible alternatives are 'simavr', SimulAVR and AVRStudio."; # Added 2025-05-31
   axmldec = throw "'axmldec' has been removed as it was broken and unmaintained for 8 years"; # Added 2025-05-17
   awesome-4-0 = awesome; # Added 2022-05-05
+  awf = throw "'awf' has been removed as the upstream project was archived in 2021"; # Added 2025-10-03
   aws-env = throw "aws-env has been removed as the upstream project was unmaintained"; # Added 2024-06-11
   aws-google-auth = throw "aws-google-auth has been removed as the upstream project was unmaintained"; # Added 2024-07-31
 
