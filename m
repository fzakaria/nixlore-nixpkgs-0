From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkycap: 26.9.6 -> 26.10.8
Date: Mon, 12 Oct 2026 16:36:01 +0000
Message-ID: <573197.c6128460683@nixpkgs.nixlore.dev>
In-Reply-To: <573197@nixpkgs.nixlore.dev>
References: <573197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573197#issuecomment-6128460683
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Here's what I have in mind when I have to package such a thing:
```nix
{
  lib,
  stdenv,
  rustPlatform,
  fetchFromForgejo,
  buildNpmPackage,
  cargo-tauri,
  glib-networking,
  gst_all_1,
  libayatana-appindicator,
  libsecret,
  perl,
  pkg-config,
  tinymist,
  webkitgtk_4_1,
  wrapGAppsHook4,
}:

let
  # from TINYMIST_VERSION in scripts/download-tinymist.sh.
  # developer says it should work with newer version, but no guarantees.
  requiredTinymistVersion = "0.15.2";
in
assert (builtins.compareVersions requiredTinymistVersion tinymist.version) <= 0;

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "inkycap";
  version = "26.9.6";
  __structuredAttrs = true;

  src = fetchFromForgejo {
    domain = "codefloe.com";
    owner = "InkyCap";
    repo = "app";
    tag = "v${finalAttrs.version}";
    hash = "sha256-X4KjRHUDYx0C61gBa5vr9i1u0DOZok1AUTwe6srVhy4=";
  };

  cargoRoot = "src-tauri";
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit (finalAttrs) src cargoRoot;
    hash = "sha256-NHlLURI2O2W28gAWGZd6Hx7lWOXn8LNeoiubReRA5Bo=";
  };
  buildAndTestSubdir = "src-tauri";

  nativeBuildInputs = [
    cargo-tauri.hook
    pkg-config
    perl
    wrapGAppsHook4
  ];

  buildInputs = [
    glib-networking
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-bad
    gst_all_1.gst-plugins-good
    gst_all_1.gst-libav
    libayatana-appindicator
    libsecret
    webkitgtk_4_1
  ];

  postPatch = ''
    # Tauri expects sidecars as binaries/<name>-<triple>.
    # make sure nixpkgs version and package version are synchronized
    install -Dm755 ${tinymist}/bin/tinymist \
      "src-tauri/binaries/inkycap-tinymist-${stdenv.hostPlatform.rust.rustcTargetSpec}"

    cp -r ${finalAttrs.finalPackage.passthru.frontend} dist

    # The frontend is already built; drop beforeBuildCommand so the
    # tauri CLI does not re-run `npm run build`
    substituteInPlace src-tauri/tauri.conf.json \
      --replace-fail '"beforeBuildCommand": "npm run build"' "" \
      --replace-fail '"beforeDevCommand": "npm run dev",' '"beforeDevCommand": "npm run dev"'
  '';

  passthru.frontend = buildNpmPackage {
    pname = "inkycap-frontend";
    inherit (finalAttrs) version src;

    npmDepsHash = "sha256-vXf4W3U5EIzqHRdUkIy1z+0+umMbR1AflQ31pJCo37M=";

    # The npm hook installs with `npm ci --ignore-scripts`, so the
    # postinstall script (patch-package) never runs. Apply the patches
    # from patches/ explicitly, before the bundle.
    preBuild = ''
      ./node_modules/.bin/patch-package
    '';

    installPhase = ''
      runHook preInstall
      cp -r dist $out
      runHook postInstall
    '';

    meta = {
      inherit (finalAttrs.meta)
        changelog
        homepage
        license
        maintainers
        ;
      description = "Frontend assets for InkyCap";
    };
  };

  doCheck = false;

  meta = {
    changelog = "https://codefloe.com/InkyCap/app/releases/tag/v${finalAttrs.version}";
    homepage = "http://inkycap.org/";
    license = lib.licenses.liliq-p-11;
    maintainers = with lib.maintainers; [ luker ];
    description = "Personal knowledge management (PKM) tool that uses Typst markup";
    longDescription = ''
      InkyCap is a personal knowledge management tool that helps you explore
      ideas and write. Tailored for academic workflows, research, writing,
      task and date awareness; InkyCap provides flexible ways to organize
      your information.
    '';
    platforms = lib.platforms.linux;
    mainProgram = "inkycap";
  };
})
```
The idea is to avoid `rec` and `let...in` statements to facilitate the overriding.
