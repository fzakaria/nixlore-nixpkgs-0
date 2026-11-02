From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: 0.4.5 -> 0.10.2
Date: Mon, 02 Nov 2026 23:54:05 +0000
Message-ID: <535812.r5745109126@nixpkgs.nixlore.dev>
In-Reply-To: <535812@nixpkgs.nixlore.dev>
References: <535812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535812#pullrequestreview-5745109126
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd be OK merging as is, but I feel like a lot can be culled.

Disclaimer: I used Claude Code to refactor the expression, specifically the installPhase. It builds and launches and seemingly works as expected. Can anyone else confirm? Apologize for being a meat proxy here, but I think we should try to simplify a bit more.

If you decide to include it, please use the Assisted-by commit trailers: `Assisted-by: Claude Code (Claude Opus 5.5)`
``` nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  bashNonInteractive,
  copyDesktopItems,
  coreutils,
  gdb,
  makeDesktopItem,
  nix-update-script,
  python3,
  qt6,
  zig_0_16,
}:

let
  pythonEnv = python3.withPackages (
    ps: with ps; [
      capstone
      keyboard
      keystone-engine
      msgpack
      pexpect
      pygdbmi
      pyqt6
    ]
  );

  gdb' = gdb.override {
    python3 = pythonEnv;
  };

  LDPath = lib.makeLibraryPath [
    (lib.getLib stdenv.cc.cc)
    gdb'
  ];
in

stdenv.mkDerivation (finalAttrs: {
  pname = "pince";
  version = "0.10.2";

  src = fetchFromGitHub {
    owner = "korcankaraokcu";
    repo = "PINCE";
    tag = "v${finalAttrs.version}";
    hash = "sha256-Tx1rQdbQo/xCwr25Io54o1tOBdwvWFK79EPOvErn5I8=";
    fetchSubmodules = true;
  };

  __structuredAttrs = true;
  strictDeps = true;

  postPatch = ''
    substituteInPlace libpince/typedefs.py \
      --replace-fail '"/bin/gdb"' '"${lib.getExe gdb'}"'
    substituteInPlace libpince/debugcore.py \
      --replace-fail 'if not os.environ.get("APPDIR"):' 'if False:'
    substituteInPlace GUI/Settings/settings.py \
      --replace-fail 'settings.value("Debug/gdb_path", type=str)' 'typedefs.PATHS.GDB'
    substituteInPlace PINCE.sh \
      --replace-fail 'SCRIPTDIR=$(cd -- "$(dirname -- "$0")" && pwd -P)' "" \
      --replace-fail 'if [ ! -d "''${SCRIPTDIR}/.venv/bin" ]; then' 'if false; then' \
      --replace-fail '. "''${SCRIPTDIR}/.venv/bin/activate"' "" \
      --replace-fail 'PYTHON="''${SCRIPTDIR}/.venv/bin/python3"' "" \
      --replace-fail 'PINCE_PY="''${SCRIPTDIR}/PINCE.py"' "" \
      --replace-fail '"$PYTHON" "$PINCE_PY"' "$out/libexec/pince" \
      --replace-fail 'agent env "$@"' 'agent ${lib.getExe' coreutils "env"} -u LC_ALL "$@"'
  '';

  nativeBuildInputs = [
    copyDesktopItems
    qt6.qttools
    qt6.wrapQtAppsHook
    zig_0_16
  ];

  buildInputs = [
    bashNonInteractive
    pythonEnv
    qt6.qtbase
    qt6.qtwayland
  ];

  dontWrapQtApps = true;

  buildPhase = ''
    runHook preBuild

    zigFlags=(-j"$NIX_BUILD_CORES" "$zigDefaultCpuFlag" -Doptimize=ReleaseFast)

    pushd libmemscan
    zig build "''${zigFlags[@]}"
    install -Dm555 zig-out/lib/libmemscan.so -t ../libpince/libmemscan/
    install -Dm444 memscan.py -t ../libpince/libmemscan/
    popd

    pushd mono_collector
    for arch in x86_64:x64 x86:x86; do
      zig build "''${zigFlags[@]}" -Dtarget=''${arch%:*}-linux-gnu
      install -Dm444 zig-out/lib/libmono_collector.so ../libpince/libmono_collector/mono_collector_''${arch#*:}.so
      zig build "''${zigFlags[@]}" -Dtarget=''${arch%:*}-windows-gnu
      install -Dm444 zig-out/bin/mono_collector.dll ../libpince/libmono_collector/mono_collector_wine_''${arch#*:}.dll
    done
    popd

    lrelease i18n/ts/*
    mkdir -p i18n/qm
    mv i18n/ts/*.qm i18n/qm/

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    install -Dm644 AUTHORS COPYING COPYING.CC-BY PINCE.py THANKS -t $out/lib/pince
    cp -r GUI i18n libpince media tr $out/lib/pince/

    install -Dm644 media/logo/ozgurozbek/pince_appimage.png \
      $out/share/icons/hicolor/512x512/apps/PINCE.png

    install -Dm755 PINCE.sh $out/bin/pince

    runHook postInstall
  '';

  preFixup = ''
    makeQtWrapper ${pythonEnv.interpreter} $out/libexec/pince \
      --chdir $out/lib/pince \
      --set PYTHONPATH $out/lib/pince \
      --set PYTHONNOUSERSITE true \
      --prefix LD_LIBRARY_PATH : ${LDPath} \
      --prefix PATH : ${lib.makeBinPath [ pythonEnv ]} \
      --add-flags $out/lib/pince/PINCE.py
  '';

  desktopItems = [
    (makeDesktopItem {
      name = "io.github.korcankaraokcu.PINCE";
      desktopName = "PINCE";
      exec = "pince";
      icon = "PINCE";
      categories = [
        "Development"
        "Debugger"
      ];
    })
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Reverse engineering tool for games (Linux alternative to Cheat Engine)";
    homepage = "https://github.com/korcankaraokcu/PINCE";
    license = with lib.licenses; [
      gpl3Plus
      cc-by-30
    ];
    maintainers = with lib.maintainers; [
      mtrsk
      yuannan
    ];
    platforms = lib.platforms.linux;
    mainProgram = "pince";
  };
})

```
Diff:
``` diff
diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index cf55f44..0d8f1eb 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -1,18 +1,16 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  nix-update-script,
-
-  zig_0_16,
+  bashNonInteractive,
+  copyDesktopItems,
+  coreutils,
+  gdb,
   makeDesktopItem,
-
-  python3Packages,
+  nix-update-script,
   python3,
-  gdb,
   qt6,
-
-  coreutils,
+  zig_0_16,
 }:
 
 let
@@ -32,17 +30,15 @@ let
     python3 = pythonEnv;
   };
 
-  # LD_LIBRARY_PATH libraries
   LDPath = lib.makeLibraryPath [
     (lib.getLib stdenv.cc.cc)
     gdb'
   ];
 in
 
-python3Packages.buildPythonApplication (finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pince";
   version = "0.10.2";
-  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "korcankaraokcu";
@@ -52,93 +48,62 @@ python3Packages.buildPythonApplication (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  postPatch = ''
+    substituteInPlace libpince/typedefs.py \
+      --replace-fail '"/bin/gdb"' '"${lib.getExe gdb'}"'
+    substituteInPlace libpince/debugcore.py \
+      --replace-fail 'if not os.environ.get("APPDIR"):' 'if False:'
+    substituteInPlace GUI/Settings/settings.py \
+      --replace-fail 'settings.value("Debug/gdb_path", type=str)' 'typedefs.PATHS.GDB'
+    substituteInPlace PINCE.sh \
+      --replace-fail 'SCRIPTDIR=$(cd -- "$(dirname -- "$0")" && pwd -P)' "" \
+      --replace-fail 'if [ ! -d "''${SCRIPTDIR}/.venv/bin" ]; then' 'if false; then' \
+      --replace-fail '. "''${SCRIPTDIR}/.venv/bin/activate"' "" \
+      --replace-fail 'PYTHON="''${SCRIPTDIR}/.venv/bin/python3"' "" \
+      --replace-fail 'PINCE_PY="''${SCRIPTDIR}/PINCE.py"' "" \
+      --replace-fail '"$PYTHON" "$PINCE_PY"' "$out/libexec/pince" \
+      --replace-fail 'agent env "$@"' 'agent ${lib.getExe' coreutils "env"} -u LC_ALL "$@"'
+  '';
+
   nativeBuildInputs = [
-    # Upstream's install.sh pins Zig 0.16.0.
-    zig_0_16
+    copyDesktopItems
     qt6.qttools
     qt6.wrapQtAppsHook
+    zig_0_16
   ];
 
   buildInputs = [
+    bashNonInteractive
     pythonEnv
-    gdb'
     qt6.qtbase
     qt6.qtwayland
   ];
 
-  postPatch = ''
-        substituteInPlace libpince/typedefs.py \
-          --replace-fail 'GDB = "/bin/gdb"' 'GDB = "${lib.getExe gdb'}"'
-
-        # The virtualenv GDB init file is absent from the Nix package.
-        substituteInPlace libpince/debugcore.py \
-          --replace-fail '    if not os.environ.get("APPDIR"):
-            send_command("source ./gdbinit_venv")
-    ' ""
-
-        if [ "$(grep -c '"/var/log/pince.log"' libpince/utils.py)" = "2" ]; then
-          substituteInPlace libpince/utils.py \
-            --replace-fail 'logger = logging.getLogger("PINCE")' \
-              'logger = logging.getLogger("PINCE")
-
-
-    def get_log_path() -> str:
-        log_dir = os.path.expanduser("~/.cache/pince")
-        os.makedirs(log_dir, exist_ok=True)
-        return os.path.join(log_dir, "pince.log")' \
-            --replace-fail '"/var/log/pince.log"' 'get_log_path()';
-        else
-          echo "libpince/utils.py: expected 2 occurrences of /var/log/pince.log";
-          exit 1;
-        fi;
-
-        substituteInPlace GUI/Settings/settings.py \
-          --replace-fail 'guiutils.own_path_as_user("/var/log/pince.log")' \
-            'guiutils.own_path_as_user(utils.get_log_path())'
-  '';
-
-  dontUseZigBuild = true;
-  dontUseZigCheck = true;
-  dontUseZigInstall = true;
-
-  # Match upstream install.sh.
-  zigBuildFlags = [ "-Doptimize=ReleaseFast" ];
+  dontWrapQtApps = true;
 
   buildPhase = ''
     runHook preBuild
 
-    # Same flags zigBuildPhase would pass, minus its --release=safe default.
-    # Without -Dcpu, zig tunes for the build machine's CPU.
-    zigFlags=(-j"$NIX_BUILD_CORES" "$zigDefaultCpuFlag")
-    concatTo zigFlags zigBuildFlags
+    zigFlags=(-j"$NIX_BUILD_CORES" "$zigDefaultCpuFlag" -Doptimize=ReleaseFast)
 
     pushd libmemscan
-
     zig build "''${zigFlags[@]}"
-
-    mkdir -p ../libpince/libmemscan
     install -Dm555 zig-out/lib/libmemscan.so -t ../libpince/libmemscan/
-    install -Dm444 memscan.py              -t ../libpince/libmemscan/
+    install -Dm444 memscan.py -t ../libpince/libmemscan/
     popd
 
-    # mono_collector (native + WINE agents, matching upstream install.sh)
     pushd mono_collector
-    mkdir -p ../libpince/libmono_collector
-
-    zig build "''${zigFlags[@]}" -Dtarget=x86_64-linux-gnu
-    install -Dm444 zig-out/lib/libmono_collector.so ../libpince/libmono_collector/mono_collector_x64.so
-
-    zig build "''${zigFlags[@]}" -Dtarget=x86-linux-gnu
-    install -Dm444 zig-out/lib/libmono_collector.so ../libpince/libmono_collector/mono_collector_x86.so
-
-    zig build "''${zigFlags[@]}" -Dtarget=x86_64-windows-gnu
-    install -Dm444 zig-out/bin/mono_collector.dll ../libpince/libmono_collector/mono_collector_wine_x64.dll
-
-    zig build "''${zigFlags[@]}" -Dtarget=x86-windows-gnu
-    install -Dm444 zig-out/bin/mono_collector.dll ../libpince/libmono_collector/mono_collector_wine_x86.dll
+    for arch in x86_64:x64 x86:x86; do
+      zig build "''${zigFlags[@]}" -Dtarget=''${arch%:*}-linux-gnu
+      install -Dm444 zig-out/lib/libmono_collector.so ../libpince/libmono_collector/mono_collector_''${arch#*:}.so
+      zig build "''${zigFlags[@]}" -Dtarget=''${arch%:*}-windows-gnu
+      install -Dm444 zig-out/bin/mono_collector.dll ../libpince/libmono_collector/mono_collector_wine_''${arch#*:}.dll
+    done
     popd
 
-    # Translations
     lrelease i18n/ts/*
     mkdir -p i18n/qm
     mv i18n/ts/*.qm i18n/qm/
@@ -146,150 +111,57 @@ python3Packages.buildPythonApplication (finalAttrs: {
     runHook postBuild
   '';
 
-  # wrapQtAppsHook only wraps ELF files; its args go through the Python wrapper instead.
-  dontWrapQtApps = true;
-
-  makeWrapperArgs = [
-    "--chdir"
-    "${placeholder "out"}/lib/pince"
-    "--set"
-    "PYTHONPATH"
-    "${placeholder "out"}/lib/pince"
-    "--prefix"
-    "LD_LIBRARY_PATH"
-    ":"
-    LDPath
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ pythonEnv ])
-  ];
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib/pince/
-    cp -r GUI i18n libpince media tr AUTHORS COPYING COPYING.CC-BY PINCE.py THANKS $out/lib/pince/
+    install -Dm644 AUTHORS COPYING COPYING.CC-BY PINCE.py THANKS -t $out/lib/pince
+    cp -r GUI i18n libpince media tr $out/lib/pince/
 
-    install -Dm644 media/logo/ozgurozbek/pince_big_transparent.png \
+    install -Dm644 media/logo/ozgurozbek/pince_appimage.png \
       $out/share/icons/hicolor/512x512/apps/PINCE.png
-    install -Dm644 media/logo/ozgurozbek/pince_small_transparent.png \
-      $out/share/icons/hicolor/256x256/apps/PINCE.png
-
-
-    install -Dm644 ${
-      makeDesktopItem {
-        name = "pince";
-        desktopName = "PINCE";
-        exec = "pince";
-        icon = "PINCE";
-        terminal = false;
-        categories = [ "Debugger" ];
-      }
-    }/share/applications/pince.desktop \
-      $out/share/applications/pince.desktop
-    cp $out/share/applications/pince.desktop \
-      $out/share/applications/io.github.korcankaraokcu.PINCE.desktop
-
-    mkdir -p $out/bin
-    ln -s $out/lib/pince/PINCE.py $out/bin/.pince-wrapped
-
-    # Privilege-escalation launcher, mirroring upstream PINCE.sh.
-    # PINCE.py itself now sets PYTHONDONTWRITEBYTECODE when running as root,
-    # so we no longer inject it here.
-    cat > $out/bin/pince << 'EOF'
-    #!/usr/bin/env bash
-    INNER="$(dirname -- "$(realpath -- "$0")")/.pince-wrapped";
 
-    if [ -n "$1" ]; then
-      PCT_DIR=$(cd -P -- "$(dirname -- "$1")" && pwd -P) || exit 1;
-      PCT_FILE="$PCT_DIR/$(basename -- "$1")";
-    fi
-
-    if [ "$(id -u)" = "0" ]; then
-      exec "$INNER" "$PCT_FILE";
-    fi
-
-    if command -v pkexec > /dev/null 2>&1; then
-      # Preserve env vars to keep settings like theme preferences.
-      # pkexec cannot pass all of env via a flag like "-E", so we
-      # rebuild the env and pass it through explicitly.
-      set --;
-      while IFS= read -r line; do
-        # Skip exported bash functions and continuation lines of multi-line values.
-        case "$line" in
-          BASH_FUNC_*%%=*) continue ;;
-          *=*) ;;
-          *) continue ;;
-        esac
-        set -- "$@" "$line";
-      done <<EOFENV
-    $(printenv)
-    EOFENV
-
-      pince_stdout=/dev/null;
-      pince_stderr=/dev/null;
-      [ -t 1 ] && pince_stdout="/proc/$$/fd/1";
-      [ -t 2 ] && pince_stderr="/proc/$$/fd/2";
-
-      # LC_ALL=C is only for matching pkexec's messages below. pkexec keeps
-      # LC_ALL, so unset it for PINCE ("$@" restores the user's own value).
-      pkexec_err=$(LC_ALL=C pkexec --disable-internal-agent ${coreutils}/bin/env -u LC_ALL "$@" \
-        sh -c 'out=$1; err=$2; shift 2; exec "$@" >"$out" 2>"$err"' \
-        sh "$pince_stdout" "$pince_stderr" "$INNER" "$PCT_FILE" \
-        2>&1 >/dev/null);
-      pkexec_status=$?;
-
-      case "$pkexec_err" in
-        *"No authentication agent found"*) ;;
-        *"Request dismissed"*) exit 126 ;;
-        *)
-          if [ -n "$pkexec_err" ]; then
-            printf '%s\n' "$pkexec_err" >&2;
-          fi
-          exit "$pkexec_status";
-          ;;
-      esac
-    fi
-
-    if command -v sudo > /dev/null 2>&1; then
-      # Debian/Ubuntu drops PATH through sudo even with -E, so force it.
-      sudo -E --preserve-env=PATH "$INNER" "$PCT_FILE";
-    else
-      echo "No supported privilege escalation utility found.";
-      exit 1;
-    fi
-    EOF
-
-    chmod +x $out/bin/pince;
+    install -Dm755 PINCE.sh $out/bin/pince
 
     runHook postInstall
   '';
 
   preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeQtWrapper ${pythonEnv.interpreter} $out/libexec/pince \
+      --chdir $out/lib/pince \
+      --set PYTHONPATH $out/lib/pince \
+      --set PYTHONNOUSERSITE true \
+      --prefix LD_LIBRARY_PATH : ${LDPath} \
+      --prefix PATH : ${lib.makeBinPath [ pythonEnv ]} \
+      --add-flags $out/lib/pince/PINCE.py
   '';
 
-  postFixup = ''
-    wrapPythonProgramsIn "$out/lib/pince" "$out ''${pythonPath[*]}"
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = "io.github.korcankaraokcu.PINCE";
+      desktopName = "PINCE";
+      exec = "pince";
+      icon = "PINCE";
+      categories = [
+        "Development"
+        "Debugger"
+      ];
+    })
+  ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Reverse engineering tool for games (Linux alternative to Cheat Engine)";
     homepage = "https://github.com/korcankaraokcu/PINCE";
-    mainProgram = "pince";
     license = with lib.licenses; [
       gpl3Plus
       cc-by-30
     ];
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       mtrsk
       yuannan
     ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pince";
   };
 })
```
