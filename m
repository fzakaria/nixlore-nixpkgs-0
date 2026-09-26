From: "luc1evln" <luc1evln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Sat, 26 Sep 2026 08:11:34 +0000
Message-ID: <548099.c5844511232@nixpkgs.nixlore.dev>
In-Reply-To: <548099@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#issuecomment-5844511232
X-GitHub-Login: luc1evln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ran into some issues updating  

indexeddb couldn't be found at first and logging out and in gave a:  
`Failed to load. Command engine_store_exists not found`  
probably has something to do with something [here](https://github.com/SableClient/Sable/compare/v1.21.0...v1.22.8#diff-eabcebd0ae5c9b77a5247e1bdbdb88b1869fc0c932d0ef0cf2ecf9ee5221be7cR473-R482)

the patch file is not needed anymore  
here's the updated package.nix
```nix
{
  lib,
  rustPlatform,
  addDriverRunpath,
  cargo-tauri,
  cef-binary,
  dbus,
  desktop-file-utils,
  fetchFromGitHub,
  fetchPnpmDeps,
  gtk3,
  libGL,
  libpulseaudio,
  libxkbcommon,
  nix-update-script,
  nodejs-slim_24,
  pipewire,
  pkg-config,
  pnpm_10,
  pnpmConfigHook,
  symlinkJoin,
  webkitgtk_4_1,
  writeText,
  xdg-utils,
  libayatana-appindicator,
  wrapGAppsHook3,
}:

# this uses the current default runtime for sable, which is the cef runtime.
# the wry (webkitgtk based) runtime does not have working webrtc yet.
# (July 2026) estimate for webrtc with wry is march 2027 https://blogs.igalia.com/webkit/blog/2026/wip-71/

let
  nodejs-slim = nodejs-slim_24;
  pnpm = pnpm_10.override { inherit nodejs-slim; };
  cef = cef-binary.override {
    version = "150.0.14";
    gitRevision = "7c1aa68";
    chromiumVersion = "150.0.7871.129";
    srcHashes = {
      x86_64-linux = "sha256-QO9hPkVcrNB6p8gfQl76qLb3frg/E8wo1HDuuk5h+Y8=";
      aarch64-linux = "sha256-tA4hWg9G/UDQSxXUuDO+IRjvc8Qx1cEdGOtiXg3ktk0=";
    };
  };
  # fake archive.json to prevent automatically downloading CEF here
  # as per https://github.com/tauri-apps/cef-rs/issues/426
  fakeArchiveJson = writeText "archive.json" (
    builtins.toJSON {
      name = cef.src.name;
      sha1 = "";
      type = "minimal";
    }
  );
  cefFlat = symlinkJoin {
    name = "cef-${cef.version}-flat";
    paths = [
      "${cef}/${cef.buildType}"
      "${cef}/Resources"
    ];
    postBuild = ''
      ln -s ${cef}/libcef_dll "$out/"
      ln -s ${fakeArchiveJson} "$out/archive.json"
    '';
  };
in
rustPlatform.buildRustPackage (finalAttrs: {
  __structuredAttrs = true;

  pname = "sable-desktop";
  version = "1.22.8";

  src = fetchFromGitHub {
    owner = "SableClient";
    repo = "Sable";
    tag = "v1.22.8";
    hash = "sha256-YCEHNktIGhS8YWvkgGVsqaHIS1MqDX7goHN4yrAcNLA=";
  };

  # patch to use version-identical binary packages, delete at version 1.21.1
  # patches = [ ./sableclient-npm-dist.patch ];

  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs)
      pname
      version
      src
      patches
      ;
    inherit pnpm;
    fetcherVersion = 3;
    hash = "sha256-sI0tE73l+yKS8186tUHrNAJmGD26XEe7828ohvvc+1o=";
  };

  # vite would try to use git to set these otherwise
  env = {
    VITE_BUILD_HASH = "nix";
    VITE_IS_RELEASE_TAG = "true";
    CEF_PATH = "${cefFlat}";
  };

  cargoRoot = "src-tauri";
  buildAndTestSubdir = finalAttrs.cargoRoot;

  cargoHash = "sha256-HsDTIE7YY1z+vP9eLa4E/VGnc3VPnAwy0kTffnfewoc=";
  cargoDepsName = finalAttrs.pname;

  tauriBuildFlags = "--no-sign";
  buildNoDefaultFeatures = true;
  buildFeatures = [
    "cef"
    "custom-protocol"
  ];

  # prevent writing into the user's home dir
  postPatch = ''
    substituteInPlace src-tauri/src/lib.rs \
      --replace-fail "                use tauri_plugin_deep_link::DeepLinkExt;" "" \
      --replace-fail "                app.deep_link().register_all()?;" ""
  '';

  nativeBuildInputs = [
    cargo-tauri.hook
    dbus
    desktop-file-utils
    nodejs-slim
    pkg-config
    pnpm
    pnpmConfigHook
    wrapGAppsHook3
  ];

  buildInputs = [
    gtk3
    libayatana-appindicator
    # always needed at least until https://github.com/tauri-apps/tauri/pull/15068 gets merged
    webkitgtk_4_1
  ];

  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
      --prefix LD_LIBRARY_PATH : "${
        lib.makeLibraryPath [
          libayatana-appindicator
          libGL
          libpulseaudio
          libxkbcommon
          pipewire
        ]
      }:${addDriverRunpath.driverLink}/lib"
      --suffix VK_ADD_DRIVER_FILES : "${addDriverRunpath.driverLink}/share/vulkan/icd.d"
    )
  '';

  # fix the the desktop file so e.g. oidc redirect still works, despite removing the deeplink plugin
  postFixup = ''
    desktop-file-edit \
      --set-key="Categories" --set-value="Network;InstantMessaging;Chat;" \
      --set-key="Exec" --set-value="sable %u" \
      "$out/share/applications/Sable.desktop"
    ln -s ${cef}/${cef.buildType}/* ${cef}/Resources/* "$out/bin/"
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "An almost stable Matrix client";
    homepage = "https://github.com/SableClient/Sable";
    changelog = "https://github.com/SableClient/Sable/blob/${finalAttrs.src.tag}/CHANGELOG.md";
    maintainers = with lib.maintainers; [
      fugi
      lunar-seal
      toasteruwu
    ];
    license = [
      lib.licenses.agpl3Only
    ];
    mainProgram = "sable";
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
})
```
