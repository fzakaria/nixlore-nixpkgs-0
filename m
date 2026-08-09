From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamos-devkit: drop
Date: Sun, 09 Aug 2026 19:47:02 +0000
Message-ID: <550883.patch.037ccc600a29@nixpkgs.nixlore.dev>
In-Reply-To: <550883@nixpkgs.nixlore.dev>
References: <550883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550883/commits/037ccc600a2964ce55ef874b7f8a9f7c88b62e70
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is disabled on both master and release-26.05 due to the use of cython_0.
---
 pkgs/by-name/st/steamos-devkit/package.nix | 138 ---------------------
 pkgs/top-level/aliases.nix                 |   1 +
 2 files changed, 1 insertion(+), 138 deletions(-)
 delete mode 100644 pkgs/by-name/st/steamos-devkit/package.nix

diff --git a/pkgs/by-name/st/steamos-devkit/package.nix b/pkgs/by-name/st/steamos-devkit/package.nix
deleted file mode 100644
index 6019fc719764..000000000000
--- a/pkgs/by-name/st/steamos-devkit/package.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchFromGitLab,
-  python3,
-  copyDesktopItems,
-  makeDesktopItem,
-  pkg-config,
-  SDL2,
-}:
-let
-  # steamos-devkit requires a build of the unreleased pyimgui 2.0 branch, move to pythonPackages when 2.0 is released.
-  pyimgui = python3.pkgs.buildPythonPackage {
-    pname = "pyimgui";
-    version = "2.0.0";
-    format = "setuptools";
-
-    src = fetchFromGitHub {
-      owner = "pyimgui";
-      repo = "pyimgui";
-      rev = "2.0.0";
-      fetchSubmodules = true;
-      sha256 = "sha256-sw/bLTdrnPhBhrnk5yyXCbEK4kMo+PdEvoMJ9aaZbsE=";
-    };
-
-    nativeBuildInputs = with python3.pkgs; [
-      cython_0
-      pkg-config
-      SDL2
-    ];
-
-    propagatedBuildInputs = with python3.pkgs; [
-      click
-      pyopengl
-      pysdl2
-    ];
-
-    # Requires OpenGL acceleration
-    doCheck = false;
-    pythonImportsCheck = [ "imgui" ];
-  };
-  steamos-devkit-script = ''
-    #!${python3.interpreter}
-    import os
-
-    # Change the cwd to avoid imgui using cwd which often is ~ to store the state, use the same location as the settings
-    path = os.path.expanduser(os.path.join("~", ".devkit-client-gui"))
-    os.makedirs(path, exist_ok=True)
-    os.chdir(path)
-
-    # Workaround to get pysdl to work on wayland, remove when https://gitlab.steamos.cloud/devkit/steamos-devkit/-/issues/1 is solved.
-    if os.environ.get("XDG_SESSION_TYPE") == "wayland":
-      os.environ["SDL_VIDEODRIVER"] = "wayland"
-
-    import devkit_client.gui2
-    devkit_client.gui2.main()
-  '';
-in
-python3.pkgs.buildPythonPackage rec {
-  pname = "steamos-devkit";
-  version = "0.20240216.0";
-  format = "setuptools";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.steamos.cloud";
-    owner = "devkit";
-    repo = "steamos-devkit";
-    rev = "v${version}";
-    sha256 = "sha256-eOtESkGMIjcijAFITOcYKPsXH6xH/Xcj9D+OItMqebM=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    appdirs
-    bcrypt
-    cffi
-    cryptography
-    idna
-    ifaddr
-    netifaces
-    numpy
-    paramiko
-    pycparser
-    pyimgui
-    pynacl
-    pysdl2
-    signalslot
-    six
-  ];
-
-  nativeBuildInputs = [
-    copyDesktopItems
-  ];
-
-  postUnpack = ''
-    # Find the absolute source root to link correctly to the previous root
-    prevRoot=$(realpath $sourceRoot)
-
-    # Update the source root to the devkit_client package
-    sourceRoot="$sourceRoot/client"
-
-    # Link the setup script into the new source root
-    ln -s $prevRoot/setup/shiv-linux-setup.py $sourceRoot/setup.py
-  '';
-
-  postInstall = ''
-    mkdir -p $out/bin
-
-    # These are various assets like scripts that steamos-devkit will copy to the remote device
-    cp -R ./devkit-utils $out/${python3.sitePackages}/devkit-utils
-
-    # writeScript + symlink will be ignored by wrapPythonPrograms
-    # Copying it is undesirable too, just write it directly to a script instead
-    cat << EOF > $out/bin/steamos-devkit
-    ${steamos-devkit-script}
-    EOF
-    chmod +x $out/bin/steamos-devkit
-  '';
-
-  # There are no checks for steamos-devkit
-  doCheck = false;
-  pythonImportsCheck = [ "devkit_client" ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "SteamOS-Devkit";
-      exec = "steamos-devkit";
-      desktopName = "SteamOS Devkit Client";
-    })
-  ];
-
-  meta = {
-    description = "SteamOS Devkit Client";
-    mainProgram = "steamos-devkit";
-    homepage = "https://gitlab.steamos.cloud/devkit/steamos-devkit";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ myaats ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4f01af2c23fa..d5d246fccb93 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2287,6 +2287,7 @@ mapAliases {
   steam-run-native = throw "'steam-run-native' has been renamed to/replaced by 'steam-run'"; # Converted to throw 2025-10-27
   steam-small = throw "'steam-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamcontroller = throw "'steamcontroller' has been removed due to lack of upstream maintenance. Consider using 'sc-controller' instead."; # Added 2025-09-20
+  steamos-devkit = throw "'steamos-devkit' has been removed because it was broken"; # added 2026-08-09
   steamPackages.steam = throw "'steamPackages.steam' has been renamed to/replaced by 'steam-unwrapped'"; # Converted to throw 2025-10-27
   steamPackages.steam-fhsenv = throw "'steamPackages.steam-fhsenv' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
   steamPackages.steam-fhsenv-small = throw "'steamPackages.steam-fhsenv-small' has been renamed to/replaced by 'steam'"; # Converted to throw 2025-10-27
