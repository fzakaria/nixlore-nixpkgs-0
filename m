From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] firefox-unwrapped: migrate to by-name
Date: Sat, 04 Jul 2026 23:44:51 +0000
Message-ID: <538533.patch.a01957d3318b@nixpkgs.nixlore.dev>
In-Reply-To: <538533@nixpkgs.nixlore.dev>
References: <538533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538533/commits/a01957d3318b58e7794899dc905dddaa7d2a4c99
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 .../browsers/firefox/packages/firefox.nix     |  40 --
 .../networking/browsers/firefox/update.nix    |  59 --
 .../networking/browsers/firefox/wrapper.nix   | 604 ------------------
 pkgs/by-name/fi/firefox-unwrapped/package.nix |  52 ++
 pkgs/by-name/fi/firefox-unwrapped/update.nix  |  59 ++
 pkgs/by-name/fi/firefox-unwrapped/wrapper.nix | 604 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  12 +-
 7 files changed, 716 insertions(+), 714 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/firefox/packages/firefox.nix
 delete mode 100644 pkgs/applications/networking/browsers/firefox/update.nix
 delete mode 100644 pkgs/applications/networking/browsers/firefox/wrapper.nix
 create mode 100644 pkgs/by-name/fi/firefox-unwrapped/package.nix
 create mode 100644 pkgs/by-name/fi/firefox-unwrapped/update.nix
 create mode 100644 pkgs/by-name/fi/firefox-unwrapped/wrapper.nix

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
deleted file mode 100644
index 16ec61822d5d..000000000000
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-  fetchurl,
-  nixosTests,
-  buildMozillaMach,
-}:
-
-buildMozillaMach rec {
-  pname = "firefox";
-  version = "152.0.5";
-  src = fetchurl {
-    url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "6cf2dc7f28a6a3430f2866df4ca35063cbadf234c82a34fa651e02d909e5741e50cd986fef1bd97d486b51244cb639b2b103514688347bf7f94fd16d264cc4f2";
-  };
-
-  meta = {
-    changelog = "https://www.firefox.com/en-US/firefox/${version}/releasenotes/";
-    description = "Web browser built from Firefox source tree";
-    homepage = "http://www.mozilla.com/en-US/firefox/";
-    maintainers = with lib.maintainers; [
-      booxter # darwin
-      hexa
-    ];
-    platforms = lib.platforms.unix;
-    broken = stdenv.buildPlatform.is32bit;
-    # since Firefox 60, build on 32-bit platforms fails with "out of memory".
-    # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
-    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
-    license = lib.licenses.mpl20;
-    mainProgram = "firefox";
-  };
-  tests = {
-    inherit (nixosTests) firefox;
-  };
-  updateScript = callPackage ../update.nix {
-    attrPath = "firefox-unwrapped";
-  };
-}
diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
deleted file mode 100644
index 3dbd8f717414..000000000000
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  writeScript,
-  lib,
-  xidel,
-  common-updater-scripts,
-  coreutils,
-  gnused,
-  gnugrep,
-  curl,
-  gnupg,
-  attrPath,
-  runtimeShell,
-  baseUrl ? "https://archive.mozilla.org/pub/firefox/releases/",
-  versionPrefix ? "",
-  versionSuffix ? "",
-  versionKey ? "version",
-}:
-
-writeScript "update-${attrPath}" ''
-  #!${runtimeShell}
-  PATH=${
-    lib.makeBinPath [
-      common-updater-scripts
-      coreutils
-      curl
-      gnugrep
-      gnupg
-      gnused
-      xidel
-    ]
-  }
-
-  set -eux
-  HOME=`mktemp -d`
-  export GNUPGHOME=`mktemp -d`
-  curl https://keys.openpgp.org/vks/v1/by-fingerprint/09BEED63F3462A2DFFAB3B875ECB6497C1A20256 | gpg --import -
-
-  url=${baseUrl}
-
-  # retriving latest released version
-  #  - extracts all links from the $url
-  #  - extracts lines only with number and dots followed by a slash
-  #  - removes trailing slash
-  #  - sorts everything with semver in mind
-  #  - picks up latest release
-  version=`xidel --trace -s $url --extract "//a" | \
-           grep "^${versionPrefix}[0-9.]*${versionSuffix}/$" | \
-           sed s/[/]$// | \
-           sort --version-sort | \
-           tail -n 1`
-
-  curl --silent --show-error -o "$HOME"/shasums "$url$version/SHA512SUMS"
-  curl --silent --show-error -o "$HOME"/shasums.asc "$url$version/SHA512SUMS.asc"
-  gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
-
-  hash=$(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o)
-
-  update-source-version ${attrPath} "$version" "$hash" "" --version-key=${versionKey}
-''
diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
deleted file mode 100644
index 149a3f13e54d..000000000000
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ /dev/null
@@ -1,604 +0,0 @@
-{
-  stdenv,
-  lib,
-  makeDesktopItem,
-  makeWrapper,
-  lndir,
-  config,
-  buildPackages,
-  jq,
-  xdg-utils,
-  writeText,
-
-  ## various stuff that can be plugged in
-  ffmpeg_7,
-  libxxf86vm,
-  libxxf86dga,
-  libxt,
-  libxscrnsaver,
-  libxext,
-  libx11,
-  alsa-lib,
-  libpulseaudio,
-  libcanberra-gtk3,
-  libglvnd,
-  libnotify,
-  opensc,
-  adwaita-icon-theme,
-  pipewire,
-  udev,
-  libkrb5,
-  libva,
-  libgbm,
-  cups,
-  pciutils,
-  vulkan-loader,
-  sndio,
-  libjack2,
-  speechd-minimal,
-  zlib,
-}:
-
-## configurability of the wrapper itself
-
-browser_:
-
-let
-  isDarwin = stdenv.hostPlatform.isDarwin;
-  browser =
-    # Wrapper breaks codesigning on macOS; though plugins that may require
-    # original mozilla signature (like 1Password) won't work with signatures
-    # stripped, at least the wrapped browser will launch.
-    if isDarwin then
-      browser_.overrideAttrs (
-        oldAttrs:
-        lib.optionalAttrs (oldAttrs.dontFixup or false) {
-          dontFixup = false;
-        }
-      )
-    else
-      browser_;
-  wrapper =
-    {
-      applicationName ? browser.binaryName or (lib.getName browser), # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
-      pname ? applicationName,
-      version ? lib.getVersion browser,
-      nameSuffix ? "",
-      icon ? applicationName,
-      wmClass ? applicationName,
-      nativeMessagingHosts ? [ ],
-      pkcs11Modules ? [ ],
-      useGlvnd ? (!isDarwin),
-      cfg ? config.${applicationName} or { },
-
-      ## Following options are needed for extra prefs & policies
-      # For more information about anti tracking (german website)
-      # visit https://wiki.kairaven.de/open/app/firefox
-      extraPrefs ? "",
-      extraPrefsFiles ? [ ],
-      # For more information about policies visit
-      # https://mozilla.github.io/policy-templates/
-      extraPolicies ? { },
-      extraPoliciesFiles ? [ ],
-      extraAutoConfig ? "",
-      libName ? browser.libName or applicationName, # Important for tor package or the like
-      nixExtensions ? null,
-      hasMozSystemDirPatch ? (lib.hasPrefix "firefox" pname && !lib.hasSuffix "-bin" pname),
-    }:
-
-    let
-      ffmpegSupport = browser.ffmpegSupport or false;
-      gssSupport = browser.gssSupport or false;
-      alsaSupport = browser.alsaSupport or false;
-      pipewireSupport = browser.pipewireSupport or false;
-      sndioSupport = browser.sndioSupport or false;
-      jackSupport = browser.jackSupport or false;
-      # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
-      smartcardSupport = cfg.smartcardSupport or false;
-
-      allNativeMessagingHosts = map lib.getBin (lib.unique nativeMessagingHosts);
-
-      libs =
-        lib.optionals stdenv.hostPlatform.isLinux (
-          [
-            udev
-            libva
-            libgbm
-            libnotify
-            libxscrnsaver
-            cups
-            pciutils
-            vulkan-loader
-          ]
-          ++ lib.optional (cfg.speechSynthesisSupport or true) speechd-minimal
-        )
-        ++ lib.optional pipewireSupport pipewire
-        ++ lib.optional ffmpegSupport ffmpeg_7
-        ++ lib.optional gssSupport libkrb5
-        ++ lib.optional useGlvnd libglvnd
-        ++ lib.optionals (cfg.enableQuakeLive or false) [
-          stdenv.cc
-          libx11
-          libxxf86dga
-          libxxf86vm
-          libxext
-          libxt
-          alsa-lib
-          zlib
-        ]
-        ++ lib.optional (config.pulseaudio or (!isDarwin)) libpulseaudio
-        ++ lib.optional alsaSupport alsa-lib
-        ++ lib.optional sndioSupport sndio
-        ++ lib.optional jackSupport libjack2
-        ++ lib.optional smartcardSupport opensc
-        ++ pkcs11Modules
-        ++ lib.optionals (!isDarwin) gtk_modules;
-      gtk_modules = lib.optionals (!isDarwin) [ libcanberra-gtk3 ];
-
-      # Darwin does not rename bundled binaries
-      launcherName = "${applicationName}${lib.optionalString (!isDarwin) nameSuffix}";
-
-      #########################
-      #                       #
-      #   EXTRA PREF CHANGES  #
-      #                       #
-      #########################
-      policiesJson = writeText "policies.json" (builtins.toJSON enterprisePolicies);
-
-      usesNixExtensions = nixExtensions != null;
-
-      nameArray = map (a: a.name) (lib.optionals usesNixExtensions nixExtensions);
-
-      # Check that every extension has a unique .name attribute
-      # and an extid attribute
-      extensions =
-        if nameArray != (lib.unique nameArray) then
-          throw "Firefox addon name needs to be unique"
-        else if browser.requireSigning || !browser.allowAddonSideload then
-          throw "Nix addons are only supported with signature enforcement disabled and addon sideloading enabled (eg. LibreWolf)"
-        else
-          map (
-            a:
-            if !(builtins.hasAttr "extid" a) then
-              throw "nixExtensions has an invalid entry. Missing extid attribute. Please use fetchFirefoxAddon"
-            else
-              a
-          ) (lib.optionals usesNixExtensions nixExtensions);
-
-      enterprisePolicies = {
-        policies =
-          lib.optionalAttrs usesNixExtensions {
-            ExtensionSettings = {
-              "*" = {
-                blocked_install_message = "You can't have manual extension mixed with nix extensions";
-                installation_mode = "blocked";
-              };
-            }
-            // lib.foldr (
-              e: ret:
-              ret
-              // {
-                "${e.extid}" = {
-                  installation_mode = "allowed";
-                };
-              }
-            ) { } extensions;
-
-            Extensions = {
-              Install = lib.foldr (e: ret: ret ++ [ "${e.outPath}/${e.extid}.xpi" ]) [ ] extensions;
-            };
-          }
-          // lib.optionalAttrs smartcardSupport {
-            SecurityDevices = {
-              "OpenSC PKCS#11 Module" = "opensc-pkcs11.so";
-            };
-          }
-          // extraPolicies;
-      };
-
-      mozillaCfg = ''
-        // First line must be a comment
-
-        // Disables addon signature checking
-        // to be able to install addons that do not have an extid
-        // Security is maintained because only user whitelisted addons
-        // with a checksum can be installed
-        ${lib.optionalString usesNixExtensions ''lockPref("xpinstall.signatures.required", false);''}
-      '';
-
-      #############################
-      #                           #
-      #   END EXTRA PREF CHANGES  #
-      #                           #
-      #############################
-
-    in
-    stdenv.mkDerivation (finalAttrs: {
-      __structuredAttrs = true;
-      inherit pname version;
-
-      desktopItem = makeDesktopItem (
-        {
-          name = launcherName;
-          exec = "${launcherName} --name ${wmClass} %U";
-          inherit icon;
-          desktopName = browser.applicationName;
-          startupNotify = true;
-          startupWMClass = wmClass;
-          terminal = false;
-        }
-        // (
-          if lib.strings.hasPrefix "thunderbird" libName then
-            {
-              genericName = "Email Client";
-              comment = "Read and write e-mails or RSS feeds, or manage tasks on calendars.";
-              categories = [
-                "Network"
-                "Chat"
-                "Email"
-                "Feed"
-                "GTK"
-                "News"
-              ];
-              keywords = [
-                "mail"
-                "email"
-                "e-mail"
-                "messages"
-                "rss"
-                "calendar"
-                "address book"
-                "addressbook"
-                "chat"
-              ];
-              mimeTypes = [
-                "message/rfc822"
-                "x-scheme-handler/mailto"
-                "text/calendar"
-                "text/x-vcard"
-              ];
-              actions = {
-                profile-manager-window = {
-                  name = "Profile Manager";
-                  exec = "${launcherName} --ProfileManager";
-                };
-              };
-            }
-          else
-            {
-              genericName = "Web Browser";
-              categories = [
-                "Network"
-                "WebBrowser"
-              ];
-              mimeTypes = [
-                "text/html"
-                "text/xml"
-                "application/xhtml+xml"
-                "application/vnd.mozilla.xul+xml"
-                "x-scheme-handler/http"
-                "x-scheme-handler/https"
-              ];
-              actions = {
-                new-window = {
-                  name = "New Window";
-                  exec = "${launcherName} --new-window %U";
-                };
-                new-private-window = {
-                  name = "New Private Window";
-                  exec = "${launcherName} --private-window %U";
-                };
-                profile-manager-window = {
-                  name = "Profile Manager";
-                  exec = "${launcherName} --ProfileManager";
-                };
-              };
-            }
-        )
-      );
-
-      nativeBuildInputs = [
-        makeWrapper
-        lndir
-        jq
-      ];
-      buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
-
-      makeWrapperArgs = [
-        "--prefix"
-        "LD_LIBRARY_PATH"
-        ":"
-        "${finalAttrs.libs}"
-
-        "--suffix"
-        "PATH"
-        ":"
-        "${placeholder "out"}/bin"
-
-        "--set"
-        "MOZ_APP_LAUNCHER"
-        launcherName
-
-        "--set"
-        "MOZ_LEGACY_PROFILES"
-        "1"
-
-        "--set"
-        "MOZ_ALLOW_DOWNGRADE"
-        "1"
-      ]
-      ++ lib.optionals (!isDarwin) [
-        "--suffix"
-        "GTK_PATH"
-        ":"
-        "${lib.concatStringsSep ":" finalAttrs.gtk_modules}"
-
-        "--suffix"
-        "XDG_DATA_DIRS"
-        ":"
-        "${adwaita-icon-theme}/share"
-
-        "--set-default"
-        "MOZ_ENABLE_WAYLAND"
-        "1"
-
-      ]
-      ++ lib.optionals (!xdg-utils.meta.broken && !isDarwin) [
-        # make xdg-open overridable at runtime
-        "--suffix"
-        "PATH"
-        ":"
-        "${lib.makeBinPath [ xdg-utils ]}"
-
-      ]
-      ++ lib.optionals hasMozSystemDirPatch [
-        "--set"
-        "MOZ_SYSTEM_DIR"
-        "${placeholder "out"}/lib/mozilla"
-
-      ]
-      ++ lib.optionals (!hasMozSystemDirPatch && allNativeMessagingHosts != [ ]) [
-        "--run"
-        "mkdir -p \${MOZ_HOME:-~/.mozilla}/native-messaging-hosts"
-
-      ]
-      ++ lib.optionals (!hasMozSystemDirPatch) (
-        lib.concatMap (ext: [
-          "--run"
-          "ln -sfLt \${MOZ_HOME:-~/.mozilla}/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*"
-        ]) allNativeMessagingHosts
-      );
-
-      buildCommand =
-        let
-          appPath = "Applications/${browser.applicationName}.app";
-          executablePrefix = if isDarwin then "${appPath}/Contents/MacOS" else "bin";
-          executablePath = "${executablePrefix}/${applicationName}";
-          finalBinaryPath = "${executablePath}" + lib.optionalString (!isDarwin) "${nameSuffix}";
-          sourceBinary = "${browser}/${executablePath}";
-          libDir = if isDarwin then "${appPath}/Contents/Resources" else "lib/${libName}";
-          prefsDir = if isDarwin then "${libDir}/browser/defaults/preferences" else "${libDir}/defaults/pref";
-        in
-        ''
-          if [ ! -x "${sourceBinary}" ]
-          then
-              echo "cannot find executable file \`${sourceBinary}'"
-              exit 1
-          fi
-
-          #########################
-          #                       #
-          #   EXTRA PREF CHANGES  #
-          #                       #
-          #########################
-          # Link the runtime. The executable itself has to be copied,
-          # because it will resolve paths relative to its true location.
-          # Any symbolic links have to be replicated as well.
-          cd "${browser}"
-          find . -type d -exec mkdir -p "$out"/{} \;
-
-          find . -type f \( -not -name "${applicationName}" \) -exec ln -sT "${browser}"/{} "$out"/{} \;
-
-          find . -type f \( -name "${applicationName}" -o -name "${applicationName}-bin" \) -print0 | while read -d $'\0' f; do
-            cp -P --no-preserve=mode,ownership --remove-destination "${browser}/$f" "$out/$f"
-            chmod a+rwx "$out/$f"
-          done
-
-          # fix links and absolute references
-
-          find . -type l -print0 | while read -d $'\0' l; do
-            target="$(readlink "$l")"
-            target=''${target/#"${browser}"/"$out"}
-            ln -sfT "$target" "$out/$l"
-          done
-
-          # Disable update checks
-          touch "$out/${libDir}/is-packaged-app"
-
-          cd "$out"
-
-        ''
-        + lib.optionalString isDarwin ''
-          cd "${appPath}"
-
-          # The omni.ja files have to be copied and not symlinked, otherwise tabs crash.
-          # Maybe related to how omni.ja file is mmapped into memory. See:
-          # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
-          #
-          # Mach-O shared libraries must be copied, not symlinked, otherwise some
-          # functionality like the Crypto API and audio decoding is broken.
-          find . -type l -print0 |
-          while IFS= read -r -d "" file; do
-            case "$(basename "$file")" in
-              omni.ja)
-                ;;
-              *)
-                # Copy if the symlink resolves to a Mach-O dylib
-                otool -l "$file" 2>/dev/null | grep -q 'LC_ID_DYLIB' || continue
-                ;;
-            esac
-
-            rm "$file"
-            cp "${browser}/${appPath}/''${file#./}" "$file"
-          done
-
-          # Copy any embedded .app directories; plugin-container fails to start otherwise.
-          for dir in $(find . -type d -name '*.app'); do
-            rm -r "$dir"
-            cp -r "${browser}/${appPath}/$dir" "$dir"
-          done
-
-          cd ..
-
-        ''
-        + ''
-
-          # create the wrapper
-
-          executablePrefix="$out/${executablePrefix}"
-          executablePath="$out/${executablePath}"
-          oldWrapperArgs=()
-
-          if [[ -L $executablePath ]]; then
-            # Symbolic link: wrap the link's target.
-            oldExe="$(readlink -v --canonicalize-existing "$executablePath")"
-            rm "$executablePath"
-          elif wrapperCmd=$(${buildPackages.makeBinaryWrapper.extractCmd} "$executablePath"); [[ $wrapperCmd ]]; then
-            # If the executable is a binary wrapper, we need to update its target to
-            # point to $out, but we can't just edit the binary in-place because of length
-            # issues. So we extract the command used to create the wrapper and add the
-            # arguments to our wrapper.
-            parseMakeCWrapperCall() {
-              shift # makeCWrapper
-              oldExe=$1; shift
-              oldWrapperArgs=("$@")
-            }
-            eval "parseMakeCWrapperCall ''${wrapperCmd//"${browser}"/"$out"}"
-            rm "$executablePath"
-          else
-            if read -rn2 shebang < "$executablePath" && [[ $shebang == '#!' ]]; then
-              # Shell wrapper: patch in place to point to $out.
-              sed -i "s@${browser}@$out@g" "$executablePath"
-            fi
-            # Suffix the executable with -old, because -wrapped might already be used by the old wrapper.
-            oldExe="$executablePrefix/.${applicationName}"-old
-            mv "$executablePath" "$oldExe"
-          fi
-        ''
-        + lib.optionalString (!isDarwin) ''
-          appendToVar makeWrapperArgs --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
-        ''
-        + ''
-          concatTo makeWrapperArgs oldWrapperArgs
-
-          makeWrapper "$oldExe" "$out/${finalBinaryPath}" "''${makeWrapperArgs[@]}"
-
-          #############################
-          #                           #
-          #   END EXTRA PREF CHANGES  #
-          #                           #
-          #############################
-        ''
-        + lib.optionalString (!isDarwin) ''
-          if [ -e "${browser}/share/icons" ]; then
-              mkdir -p "$out/share"
-              ln -s "${browser}/share/icons" "$out/share/icons"
-          else
-              for res in 16 32 48 64 128; do
-              mkdir -p "$out/share/icons/hicolor/''${res}x''${res}/apps"
-              icon=$( find "${browser}/lib/" -name "default''${res}.png" )
-                if [ -e "$icon" ]; then ln -s "$icon" \
-                  "$out/share/icons/hicolor/''${res}x''${res}/apps/${icon}.png"
-                fi
-              done
-          fi
-
-          install -m 644 -D -t $out/share/applications $desktopItem/share/applications/*
-
-        ''
-        + lib.optionalString hasMozSystemDirPatch ''
-          mkdir -p $out/lib/mozilla/native-messaging-hosts
-          for ext in ${toString allNativeMessagingHosts}; do
-              ln -sLt $out/lib/mozilla/native-messaging-hosts $ext/lib/mozilla/native-messaging-hosts/*
-          done
-        ''
-        + ''
-
-          mkdir -p $out/lib/mozilla/pkcs11-modules
-          for ext in ${toString pkcs11Modules}; do
-              ln -sLt $out/lib/mozilla/pkcs11-modules $ext/lib/mozilla/pkcs11-modules/*
-          done
-
-
-          #########################
-          #                       #
-          #   EXTRA PREF CHANGES  #
-          #                       #
-          #########################
-          # user customization
-          libDir="$out/${libDir}"
-
-          # creating policies.json
-          mkdir -p "$libDir/distribution"
-
-          POL_PATH="$libDir/distribution/policies.json"
-          rm -f "$POL_PATH"
-          cat ${policiesJson} >> "$POL_PATH"
-
-          extraPoliciesFiles=(${toString extraPoliciesFiles})
-          for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
-            jq -s '.[0] * .[1]' $extraPoliciesFile "$POL_PATH" > .tmp.json
-            mv .tmp.json "$POL_PATH"
-          done
-
-          # preparing for autoconfig
-          prefsDir="$out/${prefsDir}"
-          mkdir -p "$prefsDir"
-
-          cat > "$prefsDir/autoconfig.js" << EOF
-          pref("general.config.filename", "mozilla.cfg");
-          pref("general.config.obscure_value", 0);
-          ${extraAutoConfig}
-          EOF
-
-          cat > "$libDir/mozilla.cfg" << EOF
-          ${mozillaCfg}
-          EOF
-
-          extraPrefsFiles=(${toString extraPrefsFiles})
-          for extraPrefsFile in "''${extraPrefsFiles[@]}"; do
-            cat "$extraPrefsFile" >> "$libDir/mozilla.cfg"
-          done
-
-          cat >> "$libDir/mozilla.cfg" << EOF
-          ${extraPrefs}
-          EOF
-
-          mkdir -p "$libDir/distribution/extensions"
-
-          #############################
-          #                           #
-          #   END EXTRA PREF CHANGES  #
-          #                           #
-          #############################
-        '';
-
-      preferLocalBuild = true;
-
-      libs = lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
-      gtk_modules = map (x: x + x.gtkModule) gtk_modules;
-
-      passthru = {
-        unwrapped = browser;
-      };
-
-      disallowedRequisites = [ stdenv.cc ];
-      meta = browser.meta // {
-        inherit (browser.meta) description;
-        mainProgram = launcherName;
-        hydraPlatforms = [ ];
-        priority = (browser.meta.priority or lib.meta.defaultPriority) - 1; # prefer wrapper over the package
-      };
-    });
-in
-lib.makeOverridable wrapper
diff --git a/pkgs/by-name/fi/firefox-unwrapped/package.nix b/pkgs/by-name/fi/firefox-unwrapped/package.nix
new file mode 100644
index 000000000000..33c792af86c3
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-unwrapped/package.nix
@@ -0,0 +1,52 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+  fetchurl,
+  nixosTests,
+  buildMozillaMach,
+}:
+
+let
+  basePackage = buildMozillaMach rec {
+    pname = "firefox";
+    version = "152.0.5";
+
+    src = fetchurl {
+      url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
+      sha512 = "6cf2dc7f28a6a3430f2866df4ca35063cbadf234c82a34fa651e02d909e5741e50cd986fef1bd97d486b51244cb639b2b103514688347bf7f94fd16d264cc4f2";
+    };
+
+    meta = {
+      changelog = "https://www.firefox.com/en-US/firefox/${version}/releasenotes/";
+      description = "Web browser built from Firefox source tree";
+      homepage = "http://www.mozilla.com/en-US/firefox/";
+      maintainers = with lib.maintainers; [
+        booxter # darwin
+        hexa
+      ];
+      platforms = lib.platforms.unix;
+      broken = stdenv.buildPlatform.is32bit;
+      # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+      # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+      maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
+      license = lib.licenses.mpl20;
+      mainProgram = "firefox";
+    };
+
+    tests = {
+      inherit (nixosTests) firefox;
+    };
+
+    # Localized for RFC 140
+    updateScript = callPackage ./update.nix {
+      attrPath = "firefox-unwrapped";
+    };
+  };
+in
+basePackage.overrideAttrs (old: {
+  passthru = (old.passthru or { }) // {
+    # Exported safely for the beta/devedition/esr variants
+    updateScriptModule = ./update.nix;
+  };
+})
diff --git a/pkgs/by-name/fi/firefox-unwrapped/update.nix b/pkgs/by-name/fi/firefox-unwrapped/update.nix
new file mode 100644
index 000000000000..3dbd8f717414
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-unwrapped/update.nix
@@ -0,0 +1,59 @@
+{
+  writeScript,
+  lib,
+  xidel,
+  common-updater-scripts,
+  coreutils,
+  gnused,
+  gnugrep,
+  curl,
+  gnupg,
+  attrPath,
+  runtimeShell,
+  baseUrl ? "https://archive.mozilla.org/pub/firefox/releases/",
+  versionPrefix ? "",
+  versionSuffix ? "",
+  versionKey ? "version",
+}:
+
+writeScript "update-${attrPath}" ''
+  #!${runtimeShell}
+  PATH=${
+    lib.makeBinPath [
+      common-updater-scripts
+      coreutils
+      curl
+      gnugrep
+      gnupg
+      gnused
+      xidel
+    ]
+  }
+
+  set -eux
+  HOME=`mktemp -d`
+  export GNUPGHOME=`mktemp -d`
+  curl https://keys.openpgp.org/vks/v1/by-fingerprint/09BEED63F3462A2DFFAB3B875ECB6497C1A20256 | gpg --import -
+
+  url=${baseUrl}
+
+  # retriving latest released version
+  #  - extracts all links from the $url
+  #  - extracts lines only with number and dots followed by a slash
+  #  - removes trailing slash
+  #  - sorts everything with semver in mind
+  #  - picks up latest release
+  version=`xidel --trace -s $url --extract "//a" | \
+           grep "^${versionPrefix}[0-9.]*${versionSuffix}/$" | \
+           sed s/[/]$// | \
+           sort --version-sort | \
+           tail -n 1`
+
+  curl --silent --show-error -o "$HOME"/shasums "$url$version/SHA512SUMS"
+  curl --silent --show-error -o "$HOME"/shasums.asc "$url$version/SHA512SUMS.asc"
+  gpgv --keyring="$GNUPGHOME"/pubring.kbx "$HOME"/shasums.asc "$HOME"/shasums
+
+  hash=$(grep '\.source\.tar\.xz$' "$HOME"/shasums | grep '^[^ ]*' -o)
+
+  update-source-version ${attrPath} "$version" "$hash" "" --version-key=${versionKey}
+''
diff --git a/pkgs/by-name/fi/firefox-unwrapped/wrapper.nix b/pkgs/by-name/fi/firefox-unwrapped/wrapper.nix
new file mode 100644
index 000000000000..149a3f13e54d
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-unwrapped/wrapper.nix
@@ -0,0 +1,604 @@
+{
+  stdenv,
+  lib,
+  makeDesktopItem,
+  makeWrapper,
+  lndir,
+  config,
+  buildPackages,
+  jq,
+  xdg-utils,
+  writeText,
+
+  ## various stuff that can be plugged in
+  ffmpeg_7,
+  libxxf86vm,
+  libxxf86dga,
+  libxt,
+  libxscrnsaver,
+  libxext,
+  libx11,
+  alsa-lib,
+  libpulseaudio,
+  libcanberra-gtk3,
+  libglvnd,
+  libnotify,
+  opensc,
+  adwaita-icon-theme,
+  pipewire,
+  udev,
+  libkrb5,
+  libva,
+  libgbm,
+  cups,
+  pciutils,
+  vulkan-loader,
+  sndio,
+  libjack2,
+  speechd-minimal,
+  zlib,
+}:
+
+## configurability of the wrapper itself
+
+browser_:
+
+let
+  isDarwin = stdenv.hostPlatform.isDarwin;
+  browser =
+    # Wrapper breaks codesigning on macOS; though plugins that may require
+    # original mozilla signature (like 1Password) won't work with signatures
+    # stripped, at least the wrapped browser will launch.
+    if isDarwin then
+      browser_.overrideAttrs (
+        oldAttrs:
+        lib.optionalAttrs (oldAttrs.dontFixup or false) {
+          dontFixup = false;
+        }
+      )
+    else
+      browser_;
+  wrapper =
+    {
+      applicationName ? browser.binaryName or (lib.getName browser), # Note: this is actually *binary* name and is different from browser.applicationName, which is *app* name!
+      pname ? applicationName,
+      version ? lib.getVersion browser,
+      nameSuffix ? "",
+      icon ? applicationName,
+      wmClass ? applicationName,
+      nativeMessagingHosts ? [ ],
+      pkcs11Modules ? [ ],
+      useGlvnd ? (!isDarwin),
+      cfg ? config.${applicationName} or { },
+
+      ## Following options are needed for extra prefs & policies
+      # For more information about anti tracking (german website)
+      # visit https://wiki.kairaven.de/open/app/firefox
+      extraPrefs ? "",
+      extraPrefsFiles ? [ ],
+      # For more information about policies visit
+      # https://mozilla.github.io/policy-templates/
+      extraPolicies ? { },
+      extraPoliciesFiles ? [ ],
+      extraAutoConfig ? "",
+      libName ? browser.libName or applicationName, # Important for tor package or the like
+      nixExtensions ? null,
+      hasMozSystemDirPatch ? (lib.hasPrefix "firefox" pname && !lib.hasSuffix "-bin" pname),
+    }:
+
+    let
+      ffmpegSupport = browser.ffmpegSupport or false;
+      gssSupport = browser.gssSupport or false;
+      alsaSupport = browser.alsaSupport or false;
+      pipewireSupport = browser.pipewireSupport or false;
+      sndioSupport = browser.sndioSupport or false;
+      jackSupport = browser.jackSupport or false;
+      # PCSC-Lite daemon (services.pcscd) also must be enabled for firefox to access smartcards
+      smartcardSupport = cfg.smartcardSupport or false;
+
+      allNativeMessagingHosts = map lib.getBin (lib.unique nativeMessagingHosts);
+
+      libs =
+        lib.optionals stdenv.hostPlatform.isLinux (
+          [
+            udev
+            libva
+            libgbm
+            libnotify
+            libxscrnsaver
+            cups
+            pciutils
+            vulkan-loader
+          ]
+          ++ lib.optional (cfg.speechSynthesisSupport or true) speechd-minimal
+        )
+        ++ lib.optional pipewireSupport pipewire
+        ++ lib.optional ffmpegSupport ffmpeg_7
+        ++ lib.optional gssSupport libkrb5
+        ++ lib.optional useGlvnd libglvnd
+        ++ lib.optionals (cfg.enableQuakeLive or false) [
+          stdenv.cc
+          libx11
+          libxxf86dga
+          libxxf86vm
+          libxext
+          libxt
+          alsa-lib
+          zlib
+        ]
+        ++ lib.optional (config.pulseaudio or (!isDarwin)) libpulseaudio
+        ++ lib.optional alsaSupport alsa-lib
+        ++ lib.optional sndioSupport sndio
+        ++ lib.optional jackSupport libjack2
+        ++ lib.optional smartcardSupport opensc
+        ++ pkcs11Modules
+        ++ lib.optionals (!isDarwin) gtk_modules;
+      gtk_modules = lib.optionals (!isDarwin) [ libcanberra-gtk3 ];
+
+      # Darwin does not rename bundled binaries
+      launcherName = "${applicationName}${lib.optionalString (!isDarwin) nameSuffix}";
+
+      #########################
+      #                       #
+      #   EXTRA PREF CHANGES  #
+      #                       #
+      #########################
+      policiesJson = writeText "policies.json" (builtins.toJSON enterprisePolicies);
+
+      usesNixExtensions = nixExtensions != null;
+
+      nameArray = map (a: a.name) (lib.optionals usesNixExtensions nixExtensions);
+
+      # Check that every extension has a unique .name attribute
+      # and an extid attribute
+      extensions =
+        if nameArray != (lib.unique nameArray) then
+          throw "Firefox addon name needs to be unique"
+        else if browser.requireSigning || !browser.allowAddonSideload then
+          throw "Nix addons are only supported with signature enforcement disabled and addon sideloading enabled (eg. LibreWolf)"
+        else
+          map (
+            a:
+            if !(builtins.hasAttr "extid" a) then
+              throw "nixExtensions has an invalid entry. Missing extid attribute. Please use fetchFirefoxAddon"
+            else
+              a
+          ) (lib.optionals usesNixExtensions nixExtensions);
+
+      enterprisePolicies = {
+        policies =
+          lib.optionalAttrs usesNixExtensions {
+            ExtensionSettings = {
+              "*" = {
+                blocked_install_message = "You can't have manual extension mixed with nix extensions";
+                installation_mode = "blocked";
+              };
+            }
+            // lib.foldr (
+              e: ret:
+              ret
+              // {
+                "${e.extid}" = {
+                  installation_mode = "allowed";
+                };
+              }
+            ) { } extensions;
+
+            Extensions = {
+              Install = lib.foldr (e: ret: ret ++ [ "${e.outPath}/${e.extid}.xpi" ]) [ ] extensions;
+            };
+          }
+          // lib.optionalAttrs smartcardSupport {
+            SecurityDevices = {
+              "OpenSC PKCS#11 Module" = "opensc-pkcs11.so";
+            };
+          }
+          // extraPolicies;
+      };
+
+      mozillaCfg = ''
+        // First line must be a comment
+
+        // Disables addon signature checking
+        // to be able to install addons that do not have an extid
+        // Security is maintained because only user whitelisted addons
+        // with a checksum can be installed
+        ${lib.optionalString usesNixExtensions ''lockPref("xpinstall.signatures.required", false);''}
+      '';
+
+      #############################
+      #                           #
+      #   END EXTRA PREF CHANGES  #
+      #                           #
+      #############################
+
+    in
+    stdenv.mkDerivation (finalAttrs: {
+      __structuredAttrs = true;
+      inherit pname version;
+
+      desktopItem = makeDesktopItem (
+        {
+          name = launcherName;
+          exec = "${launcherName} --name ${wmClass} %U";
+          inherit icon;
+          desktopName = browser.applicationName;
+          startupNotify = true;
+          startupWMClass = wmClass;
+          terminal = false;
+        }
+        // (
+          if lib.strings.hasPrefix "thunderbird" libName then
+            {
+              genericName = "Email Client";
+              comment = "Read and write e-mails or RSS feeds, or manage tasks on calendars.";
+              categories = [
+                "Network"
+                "Chat"
+                "Email"
+                "Feed"
+                "GTK"
+                "News"
+              ];
+              keywords = [
+                "mail"
+                "email"
+                "e-mail"
+                "messages"
+                "rss"
+                "calendar"
+                "address book"
+                "addressbook"
+                "chat"
+              ];
+              mimeTypes = [
+                "message/rfc822"
+                "x-scheme-handler/mailto"
+                "text/calendar"
+                "text/x-vcard"
+              ];
+              actions = {
+                profile-manager-window = {
+                  name = "Profile Manager";
+                  exec = "${launcherName} --ProfileManager";
+                };
+              };
+            }
+          else
+            {
+              genericName = "Web Browser";
+              categories = [
+                "Network"
+                "WebBrowser"
+              ];
+              mimeTypes = [
+                "text/html"
+                "text/xml"
+                "application/xhtml+xml"
+                "application/vnd.mozilla.xul+xml"
+                "x-scheme-handler/http"
+                "x-scheme-handler/https"
+              ];
+              actions = {
+                new-window = {
+                  name = "New Window";
+                  exec = "${launcherName} --new-window %U";
+                };
+                new-private-window = {
+                  name = "New Private Window";
+                  exec = "${launcherName} --private-window %U";
+                };
+                profile-manager-window = {
+                  name = "Profile Manager";
+                  exec = "${launcherName} --ProfileManager";
+                };
+              };
+            }
+        )
+      );
+
+      nativeBuildInputs = [
+        makeWrapper
+        lndir
+        jq
+      ];
+      buildInputs = lib.optionals (!isDarwin) [ browser.gtk3 ];
+
+      makeWrapperArgs = [
+        "--prefix"
+        "LD_LIBRARY_PATH"
+        ":"
+        "${finalAttrs.libs}"
+
+        "--suffix"
+        "PATH"
+        ":"
+        "${placeholder "out"}/bin"
+
+        "--set"
+        "MOZ_APP_LAUNCHER"
+        launcherName
+
+        "--set"
+        "MOZ_LEGACY_PROFILES"
+        "1"
+
+        "--set"
+        "MOZ_ALLOW_DOWNGRADE"
+        "1"
+      ]
+      ++ lib.optionals (!isDarwin) [
+        "--suffix"
+        "GTK_PATH"
+        ":"
+        "${lib.concatStringsSep ":" finalAttrs.gtk_modules}"
+
+        "--suffix"
+        "XDG_DATA_DIRS"
+        ":"
+        "${adwaita-icon-theme}/share"
+
+        "--set-default"
+        "MOZ_ENABLE_WAYLAND"
+        "1"
+
+      ]
+      ++ lib.optionals (!xdg-utils.meta.broken && !isDarwin) [
+        # make xdg-open overridable at runtime
+        "--suffix"
+        "PATH"
+        ":"
+        "${lib.makeBinPath [ xdg-utils ]}"
+
+      ]
+      ++ lib.optionals hasMozSystemDirPatch [
+        "--set"
+        "MOZ_SYSTEM_DIR"
+        "${placeholder "out"}/lib/mozilla"
+
+      ]
+      ++ lib.optionals (!hasMozSystemDirPatch && allNativeMessagingHosts != [ ]) [
+        "--run"
+        "mkdir -p \${MOZ_HOME:-~/.mozilla}/native-messaging-hosts"
+
+      ]
+      ++ lib.optionals (!hasMozSystemDirPatch) (
+        lib.concatMap (ext: [
+          "--run"
+          "ln -sfLt \${MOZ_HOME:-~/.mozilla}/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*"
+        ]) allNativeMessagingHosts
+      );
+
+      buildCommand =
+        let
+          appPath = "Applications/${browser.applicationName}.app";
+          executablePrefix = if isDarwin then "${appPath}/Contents/MacOS" else "bin";
+          executablePath = "${executablePrefix}/${applicationName}";
+          finalBinaryPath = "${executablePath}" + lib.optionalString (!isDarwin) "${nameSuffix}";
+          sourceBinary = "${browser}/${executablePath}";
+          libDir = if isDarwin then "${appPath}/Contents/Resources" else "lib/${libName}";
+          prefsDir = if isDarwin then "${libDir}/browser/defaults/preferences" else "${libDir}/defaults/pref";
+        in
+        ''
+          if [ ! -x "${sourceBinary}" ]
+          then
+              echo "cannot find executable file \`${sourceBinary}'"
+              exit 1
+          fi
+
+          #########################
+          #                       #
+          #   EXTRA PREF CHANGES  #
+          #                       #
+          #########################
+          # Link the runtime. The executable itself has to be copied,
+          # because it will resolve paths relative to its true location.
+          # Any symbolic links have to be replicated as well.
+          cd "${browser}"
+          find . -type d -exec mkdir -p "$out"/{} \;
+
+          find . -type f \( -not -name "${applicationName}" \) -exec ln -sT "${browser}"/{} "$out"/{} \;
+
+          find . -type f \( -name "${applicationName}" -o -name "${applicationName}-bin" \) -print0 | while read -d $'\0' f; do
+            cp -P --no-preserve=mode,ownership --remove-destination "${browser}/$f" "$out/$f"
+            chmod a+rwx "$out/$f"
+          done
+
+          # fix links and absolute references
+
+          find . -type l -print0 | while read -d $'\0' l; do
+            target="$(readlink "$l")"
+            target=''${target/#"${browser}"/"$out"}
+            ln -sfT "$target" "$out/$l"
+          done
+
+          # Disable update checks
+          touch "$out/${libDir}/is-packaged-app"
+
+          cd "$out"
+
+        ''
+        + lib.optionalString isDarwin ''
+          cd "${appPath}"
+
+          # The omni.ja files have to be copied and not symlinked, otherwise tabs crash.
+          # Maybe related to how omni.ja file is mmapped into memory. See:
+          # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
+          #
+          # Mach-O shared libraries must be copied, not symlinked, otherwise some
+          # functionality like the Crypto API and audio decoding is broken.
+          find . -type l -print0 |
+          while IFS= read -r -d "" file; do
+            case "$(basename "$file")" in
+              omni.ja)
+                ;;
+              *)
+                # Copy if the symlink resolves to a Mach-O dylib
+                otool -l "$file" 2>/dev/null | grep -q 'LC_ID_DYLIB' || continue
+                ;;
+            esac
+
+            rm "$file"
+            cp "${browser}/${appPath}/''${file#./}" "$file"
+          done
+
+          # Copy any embedded .app directories; plugin-container fails to start otherwise.
+          for dir in $(find . -type d -name '*.app'); do
+            rm -r "$dir"
+            cp -r "${browser}/${appPath}/$dir" "$dir"
+          done
+
+          cd ..
+
+        ''
+        + ''
+
+          # create the wrapper
+
+          executablePrefix="$out/${executablePrefix}"
+          executablePath="$out/${executablePath}"
+          oldWrapperArgs=()
+
+          if [[ -L $executablePath ]]; then
+            # Symbolic link: wrap the link's target.
+            oldExe="$(readlink -v --canonicalize-existing "$executablePath")"
+            rm "$executablePath"
+          elif wrapperCmd=$(${buildPackages.makeBinaryWrapper.extractCmd} "$executablePath"); [[ $wrapperCmd ]]; then
+            # If the executable is a binary wrapper, we need to update its target to
+            # point to $out, but we can't just edit the binary in-place because of length
+            # issues. So we extract the command used to create the wrapper and add the
+            # arguments to our wrapper.
+            parseMakeCWrapperCall() {
+              shift # makeCWrapper
+              oldExe=$1; shift
+              oldWrapperArgs=("$@")
+            }
+            eval "parseMakeCWrapperCall ''${wrapperCmd//"${browser}"/"$out"}"
+            rm "$executablePath"
+          else
+            if read -rn2 shebang < "$executablePath" && [[ $shebang == '#!' ]]; then
+              # Shell wrapper: patch in place to point to $out.
+              sed -i "s@${browser}@$out@g" "$executablePath"
+            fi
+            # Suffix the executable with -old, because -wrapped might already be used by the old wrapper.
+            oldExe="$executablePrefix/.${applicationName}"-old
+            mv "$executablePath" "$oldExe"
+          fi
+        ''
+        + lib.optionalString (!isDarwin) ''
+          appendToVar makeWrapperArgs --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
+        ''
+        + ''
+          concatTo makeWrapperArgs oldWrapperArgs
+
+          makeWrapper "$oldExe" "$out/${finalBinaryPath}" "''${makeWrapperArgs[@]}"
+
+          #############################
+          #                           #
+          #   END EXTRA PREF CHANGES  #
+          #                           #
+          #############################
+        ''
+        + lib.optionalString (!isDarwin) ''
+          if [ -e "${browser}/share/icons" ]; then
+              mkdir -p "$out/share"
+              ln -s "${browser}/share/icons" "$out/share/icons"
+          else
+              for res in 16 32 48 64 128; do
+              mkdir -p "$out/share/icons/hicolor/''${res}x''${res}/apps"
+              icon=$( find "${browser}/lib/" -name "default''${res}.png" )
+                if [ -e "$icon" ]; then ln -s "$icon" \
+                  "$out/share/icons/hicolor/''${res}x''${res}/apps/${icon}.png"
+                fi
+              done
+          fi
+
+          install -m 644 -D -t $out/share/applications $desktopItem/share/applications/*
+
+        ''
+        + lib.optionalString hasMozSystemDirPatch ''
+          mkdir -p $out/lib/mozilla/native-messaging-hosts
+          for ext in ${toString allNativeMessagingHosts}; do
+              ln -sLt $out/lib/mozilla/native-messaging-hosts $ext/lib/mozilla/native-messaging-hosts/*
+          done
+        ''
+        + ''
+
+          mkdir -p $out/lib/mozilla/pkcs11-modules
+          for ext in ${toString pkcs11Modules}; do
+              ln -sLt $out/lib/mozilla/pkcs11-modules $ext/lib/mozilla/pkcs11-modules/*
+          done
+
+
+          #########################
+          #                       #
+          #   EXTRA PREF CHANGES  #
+          #                       #
+          #########################
+          # user customization
+          libDir="$out/${libDir}"
+
+          # creating policies.json
+          mkdir -p "$libDir/distribution"
+
+          POL_PATH="$libDir/distribution/policies.json"
+          rm -f "$POL_PATH"
+          cat ${policiesJson} >> "$POL_PATH"
+
+          extraPoliciesFiles=(${toString extraPoliciesFiles})
+          for extraPoliciesFile in "''${extraPoliciesFiles[@]}"; do
+            jq -s '.[0] * .[1]' $extraPoliciesFile "$POL_PATH" > .tmp.json
+            mv .tmp.json "$POL_PATH"
+          done
+
+          # preparing for autoconfig
+          prefsDir="$out/${prefsDir}"
+          mkdir -p "$prefsDir"
+
+          cat > "$prefsDir/autoconfig.js" << EOF
+          pref("general.config.filename", "mozilla.cfg");
+          pref("general.config.obscure_value", 0);
+          ${extraAutoConfig}
+          EOF
+
+          cat > "$libDir/mozilla.cfg" << EOF
+          ${mozillaCfg}
+          EOF
+
+          extraPrefsFiles=(${toString extraPrefsFiles})
+          for extraPrefsFile in "''${extraPrefsFiles[@]}"; do
+            cat "$extraPrefsFile" >> "$libDir/mozilla.cfg"
+          done
+
+          cat >> "$libDir/mozilla.cfg" << EOF
+          ${extraPrefs}
+          EOF
+
+          mkdir -p "$libDir/distribution/extensions"
+
+          #############################
+          #                           #
+          #   END EXTRA PREF CHANGES  #
+          #                           #
+          #############################
+        '';
+
+      preferLocalBuild = true;
+
+      libs = lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
+      gtk_modules = map (x: x + x.gtkModule) gtk_modules;
+
+      passthru = {
+        unwrapped = browser;
+      };
+
+      disallowedRequisites = [ stdenv.cc ];
+      meta = browser.meta // {
+        inherit (browser.meta) description;
+        mainProgram = launcherName;
+        hydraPlatforms = [ ];
+        priority = (browser.meta.priority or lib.meta.defaultPriority) - 1; # prefer wrapper over the package
+      };
+    });
+in
+lib.makeOverridable wrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4eb0685fe97..fc5a29ae9218 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8672,16 +8672,6 @@ with pkgs;
   buildMozillaMach =
     opts: callPackage (import ../build-support/build-mozilla-mach/default.nix opts) { };
 
-  firefox-unwrapped = import ../applications/networking/browsers/firefox/packages/firefox.nix {
-    inherit
-      stdenv
-      lib
-      callPackage
-      fetchurl
-      nixosTests
-      buildMozillaMach
-      ;
-  };
   firefox-devedition-unwrapped =
     import ../applications/networking/browsers/firefox/packages/firefox-devedition.nix
       {
@@ -9761,7 +9751,7 @@ with pkgs;
 
   wofi-pass = callPackage ../../pkgs/tools/security/pass/wofi-pass.nix { };
 
-  wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
+  wrapFirefox = callPackage ../by-name/fi/firefox-unwrapped/wrapper.nix { };
 
   wrapThunderbird = callPackage ../applications/networking/mailreaders/thunderbird/wrapper.nix { };
 
