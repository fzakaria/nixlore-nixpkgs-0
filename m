From: "tristanlirette" <tristan_lirette@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lucaschess: init at 6.2.0
Date: Sat, 17 Oct 2026 23:21:03 +0000
Message-ID: <575433.patch.e3feb9235dfc@nixpkgs.nixlore.dev>
In-Reply-To: <575433@nixpkgs.nixlore.dev>
References: <575433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575433/commits/e3feb9235dfcfa6ff4e08b05a819d83f1162d5c8
X-GitHub-Login: tristanlirette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lucas Chess is a chess GUI for training, playing against UCI engines and
running engine tournaments.

https://lucaschess.pythonanywhere.com

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../lucaschess/absolute-file-arguments.patch  |  15 +
 .../lu/lucaschess/configurable-data-dir.patch | 275 +++++++++
 pkgs/by-name/lu/lucaschess/package.nix        | 308 ++++++++++
 .../remove-unpackaged-engines.patch           | 532 ++++++++++++++++++
 pkgs/by-name/lu/lucaschess/tests.nix          |  59 ++
 5 files changed, 1189 insertions(+)
 create mode 100644 pkgs/by-name/lu/lucaschess/absolute-file-arguments.patch
 create mode 100644 pkgs/by-name/lu/lucaschess/configurable-data-dir.patch
 create mode 100644 pkgs/by-name/lu/lucaschess/package.nix
 create mode 100644 pkgs/by-name/lu/lucaschess/remove-unpackaged-engines.patch
 create mode 100644 pkgs/by-name/lu/lucaschess/tests.nix

diff --git a/pkgs/by-name/lu/lucaschess/absolute-file-arguments.patch b/pkgs/by-name/lu/lucaschess/absolute-file-arguments.patch
new file mode 100644
index 000000000000..0fd6e3e97dd9
--- /dev/null
+++ b/pkgs/by-name/lu/lucaschess/absolute-file-arguments.patch
@@ -0,0 +1,15 @@
+diff --git a/bin/Code/__init__.py b/bin/Code/__init__.py
+index ce166e9..5b66e5f 100644
+--- a/bin/Code/__init__.py
++++ b/bin/Code/__init__.py
+@@ -11,6 +11,10 @@ Util.randomize()
+ 
+ current_dir = os.path.abspath(os.path.realpath(os.path.dirname(sys.argv[0])))
+ 
++# File arguments are relative to the launch directory
++if len(sys.argv) > 1 and sys.argv[1].lower().endswith((".pgn", ".lcdb", ".lcsb", ".bmt")):
++    sys.argv[1] = os.path.abspath(sys.argv[1])
++
+ # Where to write user data, logs and caches instead of the program folder, which may be read-only
+ folder_home: str | None = None
+ if os.environ.get("LUCASCHESS_HOME"):
diff --git a/pkgs/by-name/lu/lucaschess/configurable-data-dir.patch b/pkgs/by-name/lu/lucaschess/configurable-data-dir.patch
new file mode 100644
index 000000000000..4e536c213603
--- /dev/null
+++ b/pkgs/by-name/lu/lucaschess/configurable-data-dir.patch
@@ -0,0 +1,275 @@
+diff --git a/bin/Code/Analysis/RunAnalysis.py b/bin/Code/Analysis/RunAnalysis.py
+index c976ebe..5e9cd84 100644
+--- a/bin/Code/Analysis/RunAnalysis.py
++++ b/bin/Code/Analysis/RunAnalysis.py
+@@ -303,7 +303,7 @@ class CPU:
+ def run(filebase: str) -> None:
+     """Función principal para iniciar el análisis"""
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.analysis")
++        sys.stderr = Util.Log(Code.writable_path("./bug.analysis", "bug.analysis"))
+ 
+     app = QtWidgets.QApplication([])
+     cpu = CPU(filebase)
+diff --git a/bin/Code/Board/Eboard.py b/bin/Code/Board/Eboard.py
+index fcfe9c1..212d162 100644
+--- a/bin/Code/Board/Eboard.py
++++ b/bin/Code/Board/Eboard.py
+@@ -45,7 +45,7 @@ class Eboard:
+     def log(cad):
+         import traceback
+ 
+-        with open("dgt.log", "at", encoding="utf-8", errors="ignore") as q:
++        with open(Code.writable_path("dgt.log", "dgt.log"), "at", encoding="utf-8", errors="ignore") as q:
+             q.write(f"\n[{Util.today()}] {cad}\n")
+             q.writelines(f"    {line.strip()}\n" for line in traceback.format_stack())
+ 
+diff --git a/bin/Code/Config/ConfigPaths.py b/bin/Code/Config/ConfigPaths.py
+index 4039165..9cc09b6 100644
+--- a/bin/Code/Config/ConfigPaths.py
++++ b/bin/Code/Config/ConfigPaths.py
+@@ -5,8 +5,8 @@ from Code.Z import Util
+ 
+ 
+ class ConfigPaths:
+-    LCFILEFOLDER: str = os.path.realpath("../lc.folder")
+-    LCBASEFOLDER: str = os.path.realpath("../UserData")
++    LCFILEFOLDER: str = os.path.realpath(Code.writable_path("../lc.folder", "lc.folder"))
++    LCBASEFOLDER: str = os.path.realpath(Code.writable_path("../UserData", "UserData"))
+ 
+     def __init__(self, configuration, user):
+         self.configuration = configuration
+diff --git a/bin/Code/Engines/Engines.py b/bin/Code/Engines/Engines.py
+index 6ce3327..b9ceea6 100644
+--- a/bin/Code/Engines/Engines.py
++++ b/bin/Code/Engines/Engines.py
+@@ -284,19 +284,39 @@ class Engine:
+         stat = os.stat(self.path_exe)
+         return f"{os.path.basename(self.path_exe)}_{stat.st_size}_{stat.st_mtime}"
+ 
++    def bundled_uci_options(self):
++        # The cache shipped in the program folder describes the engines shipped there
++        path_uci_options = os.path.join(Code.folder_os, self.uci_options_sqlite)
++        folder_os = os.path.realpath(Code.folder_os) + os.sep
++        if not os.path.isfile(path_uci_options) or not os.path.realpath(self.path_exe).startswith(folder_os):
++            return None
++        with UtilSQL.DictTextSQL(path_uci_options) as dbuci:
++            key = self.key_engine()
++            return dbuci[key].split("\n") if key in dbuci else None
++
+     def read_uci_options(self):
+         if self.type == ENG_EXTERNAL:
+             path_uci_options = os.path.join(Code.configuration.paths.folder_config(), self.uci_options_sqlite)
+         else:
+-            path_uci_options = os.path.join(Code.folder_os, self.uci_options_sqlite)
++            path_uci_options = Code.writable_path(
++                os.path.join(Code.folder_os, self.uci_options_sqlite), self.uci_options_sqlite
++            )
+ 
++        in_home = self.type != ENG_EXTERNAL and Code.folder_home
+         with UtilSQL.DictTextSQL(path_uci_options) as dbuci:
+             key = self.key_engine()
++            if in_home:
++                # Invalidate when the engine executable changes
++                real_exe = os.path.realpath(self.path_exe)
++                st = os.stat(real_exe)
++                key = f"{real_exe}_{st.st_size}_{st.st_mtime}"
+             if key in dbuci:
+                 clines = dbuci[key]
+                 lines = clines.split("\n")
+             else:
+-                lines = get_uci_options(self.path_exe)
++                lines = self.bundled_uci_options() if in_home else None
++                if lines is None:
++                    lines = get_uci_options(self.path_exe)
+                 if lines:
+                     try:
+                         dbuci[key] = "\n".join(lines)
+diff --git a/bin/Code/GM/WindowGM.py b/bin/Code/GM/WindowGM.py
+index 6a37b36..a9003fa 100644
+--- a/bin/Code/GM/WindowGM.py
++++ b/bin/Code/GM/WindowGM.py
+@@ -779,7 +779,7 @@ def importar_gm(owner_gm):
+                 gm_display = f"{gm[0].upper()}{gm[1:].lower()}"
+                 with QTMessages.WaitingMessage(owner_gm, _X(_("Import %1"), gm_display), opacity=1.0):
+                     # Descargamos
+-                    fzip = f"{gm}.zip"
++                    fzip = Code.writable_path(f"{gm}.zip", f"{gm}.zip")
+                     si_bien = Util.urlretrieve(f"{web}/{gm}.zip", fzip)
+ 
+                     if si_bien:
+diff --git a/bin/Code/Kibitzers/RunKibitzer.py b/bin/Code/Kibitzers/RunKibitzer.py
+index 9214b60..4d5a932 100644
+--- a/bin/Code/Kibitzers/RunKibitzer.py
++++ b/bin/Code/Kibitzers/RunKibitzer.py
+@@ -233,7 +233,7 @@ class CPU:
+ 
+ def run(fdb):
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.kibitzers")
++        sys.stderr = Util.Log(Code.writable_path("./bug.kibitzers", "bug.kibitzers"))
+ 
+     cpu = CPU(fdb)
+     cpu.run()
+diff --git a/bin/Code/Leagues/RunLeague.py b/bin/Code/Leagues/RunLeague.py
+index 1da2b3d..79df546 100644
+--- a/bin/Code/Leagues/RunLeague.py
++++ b/bin/Code/Leagues/RunLeague.py
+@@ -70,7 +70,7 @@ class LeagueWorker(RunWorker.RunWorker):
+ 
+ def run(user, file_league_work):
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.league")
++        sys.stderr = Util.Log(Code.writable_path("./bug.league", "bug.league"))
+ 
+     app = QtWidgets.QApplication([])
+ 
+diff --git a/bin/Code/Main/Init.py b/bin/Code/Main/Init.py
+index e3916bc..b6f9f59 100644
+--- a/bin/Code/Main/Init.py
++++ b/bin/Code/Main/Init.py
+@@ -12,9 +12,9 @@ def init():
+     if __debug__:
+         from Code.Z import Debug
+ 
+-        sys.stderr = Debug.LogDebug("bug.log")
++        sys.stderr = Debug.LogDebug(Code.writable_path("bug.log", "bug.log"))
+     else:
+-        sys.stderr = Util.Log("bug.log")
++        sys.stderr = Util.Log(Code.writable_path("bug.log", "bug.log"))
+ 
+     main_procesador = Procesador.Procesador()
+     main_procesador.set_version(Code.VERSION)
+diff --git a/bin/Code/Swiss/RunSwiss.py b/bin/Code/Swiss/RunSwiss.py
+index 5a185e1..76ed617 100644
+--- a/bin/Code/Swiss/RunSwiss.py
++++ b/bin/Code/Swiss/RunSwiss.py
+@@ -69,7 +69,7 @@ class SwissWorker(RunWorker.RunWorker):
+ 
+ def run(user, file_swiss_work):
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.swiss")
++        sys.stderr = Util.Log(Code.writable_path("./bug.swiss", "bug.swiss"))
+ 
+     app = QtWidgets.QApplication([])
+ 
+diff --git a/bin/Code/Tournaments/RunTournament.py b/bin/Code/Tournaments/RunTournament.py
+index f0142f9..51a5dde 100644
+--- a/bin/Code/Tournaments/RunTournament.py
++++ b/bin/Code/Tournaments/RunTournament.py
+@@ -79,7 +79,7 @@ class TournamentWorker(RunWorker.RunWorker):
+ 
+ def run(user, file_tournament):
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.tournaments")
++        sys.stderr = Util.Log(Code.writable_path("./bug.tournaments", "bug.tournaments"))
+ 
+     app = QtWidgets.QApplication([])
+ 
+diff --git a/bin/Code/Translations/RunTranslate.py b/bin/Code/Translations/RunTranslate.py
+index 4b23624..6b69c56 100644
+--- a/bin/Code/Translations/RunTranslate.py
++++ b/bin/Code/Translations/RunTranslate.py
+@@ -22,7 +22,7 @@ from Code.QT import (
+     ScreenUtils,
+     SelectFiles,
+ )
+-from Code.Translations import RunTranslateOpenings, WorkTranslate
++from Code.Translations import RunTranslateOpenings, Translate, WorkTranslate
+ from Code.Z import Util
+ 
+ 
+@@ -644,7 +644,11 @@ class WTranslate(LCDialog.LCDialog):
+             path_mo = os.path.abspath(path_mo)
+             folder = os.path.dirname(path_mo)
+             self.configuration.write_variables("PATH_MO", folder)
+-            path_mo_ori = Code.path_resource("Locale", self.tr_actual, "LC_MESSAGES", "lucaschess.mo")
++            path_mo_ori = Code.writable_path(
++                Code.path_resource("Locale", self.tr_actual, "LC_MESSAGES", "lucaschess.mo"),
++                Util.opj("Locale", Code.VERSION, self.tr_actual, "LC_MESSAGES", "lucaschess.mo"),
++            )
++            os.makedirs(os.path.dirname(path_mo_ori), exist_ok=True)
+             shutil.copy(path_mo, path_mo_ori)
+             self.dic_translate = self.work_translate.read_dic()
+             for key, dic in self.dic_translate.items():
+@@ -674,7 +678,7 @@ class WTranslate(LCDialog.LCDialog):
+     def read_language(self, lng):
+         if lng in self.dic_languages:
+             return
+-        path_mo = Code.path_resource("Locale", lng, "LC_MESSAGES", "lucaschess.mo")
++        path_mo = Translate.Translations.get_path(lng)
+         mofile = polib.mofile(path_mo)
+         self.dic_languages[lng] = {entry.msgid: entry.msgstr for entry in mofile}
+ 
+@@ -724,7 +728,7 @@ class WTranslate(LCDialog.LCDialog):
+ 
+ def run_wtranslation(path_db):
+     if not __debug__:
+-        sys.stderr = Util.Log("./bug.wtranslation")
++        sys.stderr = Util.Log(Code.writable_path("./bug.wtranslation", "bug.wtranslation"))
+     configuration = Code.configuration = Configuration.Configuration("")
+     configuration.lee()
+ 
+diff --git a/bin/Code/Translations/Translate.py b/bin/Code/Translations/Translate.py
+index 9179257..8fa5700 100644
+--- a/bin/Code/Translations/Translate.py
++++ b/bin/Code/Translations/Translate.py
+@@ -97,6 +97,10 @@ class Translations:
+ 
+     @staticmethod
+     def get_path(lang):
++        # Prefer a catalog imported with the translation tool in this version
++        imported = Code.writable_path("", Util.opj("Locale", Code.VERSION, lang, "LC_MESSAGES", "lucaschess.mo"))
++        if imported and os.path.isfile(imported):
++            return imported
+         path_locale = Code.path_resource("Locale")
+         return f"{path_locale}/{lang}/LC_MESSAGES/lucaschess.mo"
+ 
+diff --git a/bin/Code/Translations/WorkTranslate.py b/bin/Code/Translations/WorkTranslate.py
+index 15cd549..37f4076 100644
+--- a/bin/Code/Translations/WorkTranslate.py
++++ b/bin/Code/Translations/WorkTranslate.py
+@@ -7,6 +7,7 @@ import traceback
+ import polib
+ 
+ import Code
++from Code.Translations import Translate
+ from Code.Z import XRun
+ 
+ 
+@@ -128,7 +129,7 @@ class WorkTranslate:
+         path_po = Code.path_resource("Locale", "messages.pot")
+         pofile = polib.pofile(path_po)
+ 
+-        path_mo = Code.path_resource("Locale", self.tr_actual, "LC_MESSAGES", "lucaschess.mo")
++        path_mo = Translate.Translations.get_path(self.tr_actual)
+         mofile = polib.mofile(path_mo)
+         dmo = {entry.msgid: entry.msgstr for entry in mofile}
+ 
+diff --git a/bin/Code/__init__.py b/bin/Code/__init__.py
+index 9b97439..ce166e9 100644
+--- a/bin/Code/__init__.py
++++ b/bin/Code/__init__.py
+@@ -10,9 +10,22 @@ BASE_VERSION = "C"
+ Util.randomize()
+ 
+ current_dir = os.path.abspath(os.path.realpath(os.path.dirname(sys.argv[0])))
++
++# Where to write user data, logs and caches instead of the program folder, which may be read-only
++folder_home: str | None = None
++if os.environ.get("LUCASCHESS_HOME"):
++    folder_home = os.path.realpath(os.path.expanduser(os.environ["LUCASCHESS_HOME"]))
++    os.makedirs(folder_home, exist_ok=True)
++    os.environ["LUCASCHESS_HOME"] = folder_home  # for the helper processes, which start from bin/
++
+ if current_dir:
+     os.chdir(current_dir)
+ 
++
++def writable_path(default: str, name: str) -> str:
++    return Util.opj(folder_home, name) if folder_home else default
++
++
+ lucas_chess: str | None = None  # asignado en Translate
+ 
+ if sys.platform == "win32":
diff --git a/pkgs/by-name/lu/lucaschess/package.nix b/pkgs/by-name/lu/lucaschess/package.nix
new file mode 100644
index 000000000000..d130e1f754e8
--- /dev/null
+++ b/pkgs/by-name/lu/lucaschess/package.nix
@@ -0,0 +1,308 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  fetchFromGitHub,
+  copyDesktopItems,
+  lc0,
+  makeDesktopItem,
+  makeShellWrapper,
+  p7zip,
+  python3,
+  qt6,
+  stockfish,
+}:
+
+let
+  version = "6.2.0";
+
+  # FasterCode uses x86 cpuid
+  platforms = [ "x86_64-linux" ];
+
+  src = fetchFromGitHub {
+    owner = "lukasmonk";
+    repo = "lucaschessR6";
+    tag = "R${version}";
+    # Remove prebuilt binaries, some of them unfree
+    postFetch = ''
+      cd $out/bin/OS
+      rm -r win32 linux/DigitalBoards linux/FasterCode.*
+      find linux/Engines -mindepth 1 -maxdepth 1 \
+        ! -name irina ! -name eguzki ! -name eguzkilore ! -name maia -exec rm -r {} +
+      rm linux/Engines/{irina/irina,eguzki/eguzki,eguzkilore/eguzkilore,maia/Lc0-0.27.0,maia/src.7z}
+    '';
+    hash = "sha256-N30CC7BmYOL2ieioYyhvVtMca/394cehdA4ee846xjQ=";
+  };
+
+  fastercode = python3.pkgs.toPythonModule (
+    stdenv.mkDerivation {
+      pname = "lucaschess-fastercode";
+      inherit version src;
+      sourceRoot = "${src.name}/bin/_fastercode";
+
+      nativeBuildInputs = [
+        (python3.withPackages (ps: [
+          ps.cython
+          # for distutils
+          ps.setuptools
+        ]))
+      ];
+
+      # irina/defs.h typedefs bool, a keyword in C23
+      env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
+      buildPhase = ''
+        runHook preBuild
+        # upstream's script doesn't stop on errors
+        bash -e fastercode_linux.sh
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        install -Dm555 -t $out/${python3.sitePackages} src/FasterCode*.so
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "Move generation, PGN and Polyglot core of Lucas Chess";
+        license = lib.licenses.gpl3Only;
+        inherit platforms;
+      };
+    }
+  );
+
+  # Upstream Makefiles link statically
+  buildEngine =
+    {
+      name,
+      compile,
+      license,
+      postPatch ? "",
+    }:
+    stdenv.mkDerivation {
+      pname = "lucaschess-${name}";
+      inherit version postPatch;
+      src = "${src}/bin/OS/linux/Engines/${name}/src.7z";
+
+      nativeBuildInputs = [ p7zip ];
+      unpackCmd = "7z x $curSrc";
+      sourceRoot = "src";
+
+      buildPhase = ''
+        runHook preBuild
+        ${compile}
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        install -Dm755 ${name} -t $out/bin
+        runHook postInstall
+      '';
+
+      meta = {
+        description = "UCI chess engine written by the author of Lucas Chess";
+        inherit license platforms;
+        mainProgram = name;
+      };
+    };
+
+  engines = {
+    irina = buildEngine {
+      name = "irina";
+      compile = "$CC -std=gnu17 -O3 -DNDEBUG -o irina *.c";
+      license = lib.licenses.gpl3Plus;
+    };
+    # Source headers say GPL-3.0-or-later, LICENSE.txt is the GPL-2 text
+    eguzki = buildEngine {
+      name = "eguzki";
+      compile = "$CXX -O3 -DNDEBUG -o eguzki *.cpp";
+      license = lib.licenses.gpl3Plus;
+      postPatch = eguzkiFormatFix;
+    };
+    eguzkilore = buildEngine {
+      name = "eguzkilore";
+      compile = "$CXX -O3 -DNDEBUG -o eguzkilore *.cpp";
+      license = lib.licenses.gpl3Plus;
+      postPatch = eguzkiFormatFix;
+    };
+  };
+
+  # Fix build with -Werror=format-security
+  eguzkiFormatFix = ''
+    substituteInPlace test.cpp --replace-fail 'printf(test[i]);' 'printf("%s", test[i]);'
+    substituteInPlace eval.cpp --replace-fail 'printf(factor_name[fc]);' 'printf("%s", factor_name[fc]);'
+  '';
+
+  dependencies = with python3.pkgs; [
+    charset-normalizer
+    chess
+    fastercode
+    pillow
+    polib
+    psutil
+    pyside6
+    requests
+    sortedcontainers
+  ];
+
+  # Helper processes are started with sys.executable
+  pythonEnv = python3.withPackages (_: dependencies);
+in
+python3.pkgs.buildPythonApplication (finalAttrs: {
+  pname = "lucaschess";
+  inherit version src;
+  pyproject = false;
+
+  patches = [
+    # Write user data to $LUCASCHESS_HOME instead of the install directory
+    ./configurable-data-dir.patch
+    ./absolute-file-arguments.patch
+    ./remove-unpackaged-engines.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace bin/OS/linux/OSEngines.py \
+      --replace-fail "@stockfishVersion@" "${stockfish.version}"
+
+    # Helper processes run optimized like the launcher, without PYTHONOPTIMIZE leaking into engines
+    substituteInPlace bin/Code/Z/XRun.py \
+      --replace-fail "li.append(sys.executable)" 'li.extend((sys.executable, "-O"))'
+
+    # Files copied out of the store are read-only
+    substituteInPlace bin/Code/GM/GM.py \
+      --replace-fail "shutil.copytree(folder_ori_gm, folder_gm)" \
+                     "shutil.copytree(folder_ori_gm, folder_gm, copy_function=shutil.copyfile)
+            folder_gm.chmod(0o755)" \
+      --replace-fail "shutil.copy(entry, folder_gm)" "shutil.copyfile(entry, folder_gm / entry.name)"
+    substituteInPlace bin/Code/Z/Util.py \
+      --replace-fail "shutil.copy2(origin_path, destino_path)" \
+                     "shutil.copy2(origin_path, destino_path)
+            if destino_path.is_file():
+                destino_path.chmod(destino_path.stat().st_mode | 0o200)"
+    substituteInPlace bin/Code/QT/Piezas.py \
+      --replace-fail "shutil.copy(source_file, dest_file)" "shutil.copyfile(source_file, dest_file)" \
+      --replace-fail "shutil.copy(ori, dest)" "shutil.copyfile(ori, dest)"
+
+    substituteInPlace bin/Code/Z/Update.py \
+      --replace-fail "def update(main_window):" \
+                     "def update(main_window):
+        QTMessages.message(main_window, 'This Lucas Chess is installed with Nix. Update it through Nix.')
+        return False" \
+      --replace-fail "def update_manual(main_window) -> bool:" \
+                     "def update_manual(main_window) -> bool:
+        return update(main_window)" \
+      --replace-fail "def test_update(procesador):" \
+                     "def test_update(procesador):
+        return"
+  '';
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeShellWrapper
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtsvg
+  ];
+
+  inherit dependencies;
+
+  dontBuild = true;
+  dontWrapPythonPrograms = true;
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    share=$out/share/lucaschess
+    mkdir -p $share/bin/OS/linux/Engines
+    cp -r bin/LucasR.py bin/Code $share/bin/
+    cp bin/OS/linux/OSEngines.py $share/bin/OS/linux/
+    cp -r Resources $share/
+
+    # Engines run from their own folder, next to their data
+    src_engines=bin/OS/linux/Engines
+    dst_engines=$share/bin/OS/linux/Engines
+    mkdir -p $dst_engines/{stockfish,maia,irina,eguzki,eguzkilore}
+    ln -s ${lib.getExe stockfish} $dst_engines/stockfish/stockfish
+    ln -s ${lib.getExe' lc0 "lc0"} $dst_engines/maia/lc0
+    cp $src_engines/maia/{maia-*.pb.gz,*.bin,COPYING} $dst_engines/maia/
+    ln -s ${engines.irina}/bin/irina $dst_engines/irina/irina
+    ln -s ${engines.eguzki}/bin/eguzki $dst_engines/eguzki/eguzki
+    ln -s ${engines.eguzkilore}/bin/eguzkilore $dst_engines/eguzkilore/eguzkilore
+    for name in irina eguzki eguzkilore; do
+      find $src_engines/$name -maxdepth 1 -type f ! -name $name \
+        ! -name '*.7z' ! -name '*.zip' ! -name '*.tar.gz' -exec cp -t $dst_engines/$name {} +
+    done
+
+    # WAL databases can't be read from the read-only store
+    ${python3.interpreter} - $share/Resources <<'EOF'
+    import pathlib, sqlite3, sys
+    for p in pathlib.Path(sys.argv[1]).rglob("*"):
+        if not p.is_file():
+            continue
+        with p.open("rb") as f:
+            header = f.read(19)
+        if header[:16] == b"SQLite format 3\0" and header[18] == 2:
+            con = sqlite3.connect(p)
+            con.execute("PRAGMA journal_mode=DELETE")
+            con.close()
+    EOF
+
+    # Not parallel, -j makes the output non-reproducible
+    ${python3.interpreter} -m compileall -q -o 1 --invalidation-mode unchecked-hash \
+      $share/bin/Code $share/bin/OS/linux/OSEngines.py
+
+    # Code/__init__ expands ~, also when HOME is unset
+    makeShellWrapper ${pythonEnv.interpreter} $out/bin/lucaschess \
+      --add-flags "-O $share/bin/LucasR.py" \
+      --run 'export LUCASCHESS_HOME="''${LUCASCHESS_HOME:-''${XDG_DATA_HOME:-~/.local/share}/lucaschess}"' \
+      "''${qtWrapperArgs[@]}"
+
+    install -Dm644 Resources/IntFiles/logo64r.png $out/share/icons/hicolor/64x64/apps/lucaschess.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "lucaschess";
+      desktopName = "Lucas Chess";
+      genericName = "Chess GUI";
+      comment = "Train, play against engines and run engine tournaments";
+      exec = "lucaschess %f";
+      icon = "lucaschess";
+      categories = [
+        "Game"
+        "BoardGame"
+      ];
+      mimeTypes = [ "application/x-chess-pgn" ];
+    })
+  ];
+
+  passthru = {
+    inherit fastercode engines pythonEnv;
+    tests.smoke = callPackage ./tests.nix { lucaschess = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Chess GUI for training, play against UCI engines and engine tournaments";
+    homepage = "https://lucaschess.pythonanywhere.com";
+    license = with lib.licenses; [
+      gpl3Only # Lucas Chess, Maia weights
+      gpl3Plus # engines
+      # piece sets
+      gpl2Only
+      lgpl2Only
+    ];
+    maintainers = with lib.maintainers; [ tristanlirette ];
+    mainProgram = "lucaschess";
+    inherit platforms;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/by-name/lu/lucaschess/remove-unpackaged-engines.patch b/pkgs/by-name/lu/lucaschess/remove-unpackaged-engines.patch
new file mode 100644
index 000000000000..42327409f302
--- /dev/null
+++ b/pkgs/by-name/lu/lucaschess/remove-unpackaged-engines.patch
@@ -0,0 +1,532 @@
+Only register the engines packaged in nixpkgs, and hide the features that
+need Rodent II, which isn't packaged.
+
+--- a/bin/OS/linux/OSEngines.py
++++ b/bin/OS/linux/OSEngines.py
+@@ -1,8 +1,6 @@
+ import os
+ import stat
+ 
+-import FasterCode
+-
+ from Code.Base.Constantes import ENG_INTERNAL
+ from Code.Engines import Engines
+ from Code.Z import Util
+@@ -36,8 +34,6 @@
+         # engine.read_uci_options()
+         return engine
+ 
+-    bmi2 = "-bmi2" if FasterCode.is_bmi2() else ""
+-
+     levels = list(range(1100, 2000, 100)) + [2200]
+     for level in levels:
+         cm = mas(
+@@ -45,35 +41,22 @@
+             "Reid McIlroy-Young,Ashton Anderson,Siddhartha Sen,Jon Kleinberg,Russell Wang + LcZero team",
+             str(level),
+             "https://www.maiachess.com/",
+-            "Lc0-0.27.0",
++            "lc0",
+             level,
+             folder="maia",
+             nodes_compatible=True,
+         )
+         cm.set_uci_option("WeightsFile", f"maia-{level}.pb.gz")
+-        cm.path_exe = Util.relative_path(Util.opj(folder_engines, "maia", "Lc0-0.27.0"))
++        cm.path_exe = Util.relative_path(Util.opj(folder_engines, "maia", "lc0"))
+         cm.name = f"Maia-{level}"
+         cm.set_nodes_maia(level)
+ 
+     cm = mas(
+-        "lc0",
+-        "The LCZero Authors",
+-        "0.32.0",
+-        "https://github.com/LeelaChessZero",
+-        "Lc0-0.32.0",
+-        3332,
+-        nodes_compatible=True,
+-    )
+-    cm.set_uci_option("Hash", "64")
+-    cm.set_uci_option("Threads", "2")
+-    cm.set_multipv(10, 500)
+-
+-    cm = mas(
+         "stockfish",
+         "Tord Romstad, Marco Costalba, Joona Kiiski",
+-        "19",
++        "@stockfishVersion@",
+         "https://stockfishchess.org/",
+-        "stockfish-linux-x86-64-universal",
++        "stockfish",
+         3700,
+         nodes_compatible=True
+     )
+@@ -81,398 +64,16 @@
+     cm.set_uci_option("Threads", "2")
+     cm.set_multipv(10, 256)
+ 
+-    avx2 = "-avx2" if bmi2 else ""
+-    cm = mas(
+-        "komodo",
+-        "Don Dailey, Larry Kaufman, Mark Lefler, Dmitry Pervov, Dietrich Kappe",
+-        f"dragon-1{avx2}",
+-        "https://komodochess.com/",
+-        f"dragon-linux{avx2}",
+-        3529,
+-        nodes_compatible=True,
+-    )
+-    cm.set_uci_option("Hash", "64")
+-    cm.set_uci_option("Threads", "2")
+-    cm.set_multipv(10, 218)
+-    cm.name = "Dragon-1"
+-
+-    mas("alouette", "Roland Chastain", "0.1.7", "https://codeberg.org/rchastain/alouette", "alouette64", 800)
+-
+-    mas(
+-        "amoeba",
+-        "Richard Delorme",
+-        "2.6",
+-        "https://github.com/abulmo/amoeba",
+-        "Amoeba-2.6",
+-        2911,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("andscacs", "Daniel José Queraltó", "0.95", "https://www.andscacs.com/", "Andscacs-0.95", 3240)
+-
+-    mas("arasan", "Jon Dart", "22.2", "https://www.arasanchess.org/", "Arasan-22.2", 3259)
+-
+-    is_avx2 = "avx2" in FasterCode.get_cpu_flags()
+-
+-    if is_avx2:
+-        cm = mas(
+-            "arhanpassant",
+-            "Arhan Canli",
+-            "0.13.0",
+-            "https://arhanpassant.com/engine",
+-            "arhanpassant-linux-x86_64-avx2",
+-            3500,
+-            nodes_compatible=True,
+-        )
+-
+-    mas(
+-        "asymptote",
+-        "Maximilian Lupke",
+-        "0.8",
+-        "https://github.com/malu/asymptote",
+-        "Asymptote-0.8",
+-        2909,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("beef", "Jonathan Tseng", "0.36", "https://github.com/jtseng20/Beef", "Beef-0.36", 3097)
+-
+-    mas(
+-        "cassandre",
+-        "Jean-Francois Romang, Raphael Grundrich, Thomas Adolph, Chad Koch",
+-        "0.24",
+-        "https://sourceforge.net/projects/cassandre/",
+-        "Cassandre-0.24",
+-        1140,
+-    )
+-
+-    mas("ceechess", "Tom Reinitz", "1.3.2", "https://github.com/bctboi23/CeeChess", "CeeChess-1.3.2", 2268)
+-
+-    mas("cheng", "Martin Sedlák", "4.40", "https://www.vlasak.biz/cheng", "Cheng-4.40", 2750)
+-
+-    mas("cinnamon", "Giuseppe Cannella", "1.2b", "https://cinnamonchess.altervista.org/", "Cinnamon-1.2b", 1930)
+-
+-    mas("chessika", "Laurent Chea", "2.21", "https://gitlab.com/MrPingouin/chessika", "Chessika-2.21", 1441)
+-
+-    cm = mas(
+-        "clarabit", "Salvador Pallares Bejarano", "1.00", "https://sites.google.com/site/sapabe/", "Clarabit-1.00", 2058
+-    )
+-    cm.set_uci_option("OwnBook", "false")
+-
+-    mas(
+-        "counter",
+-        "Vadim Chizhov",
+-        "3.7",
+-        "https://github.com/ChizhovVadim/CounterGo",
+-        "Counter-3.7",
+-        2963,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("critter", "Richard Vida", "1.6a", "https://www.vlasak.biz/critter", "Critter-1.6a", 3091)
+-
+-    mas("ct800", "Rasmus Althoff", "1.46", "https://www.ct800.net/", "CT800_V1.46", 2600, nodes_compatible=True)
+-
+-    mas(
+-        "daydreamer",
+-        "Aaron Becker",
+-        "1.75 JA",
+-        "https://github.com/AaronBecker/daydreamer",
+-        "Daydreamer-1.75",
+-        2670,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("delocto", "Moritz Terink", "0.61n", "https://github.com/moterink/Delocto", "Delocto-0.61n", 2625)
+-
+-    mas(
+-        "discocheck",
+-        "Lucas Braesch",
+-        "5.2.1",
+-        "https://github.com/lucasart/",
+-        "Discocheck-5.2.1",
+-        2700,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("dragontooth", "Dylan Hunn", "0.2", "https://github.com/dylhunn/dragontooth", "Dragontooth-0.2", 1225)
+-
+-    mas(
+-        "drofa",
+-        "Rhys Rustad-Elliott and Alexander Litov",
+-        "3.3.0",
+-        "https://github.com/justNo4b/Drofa",
+-        "Drofa-3.3.0",
+-        2642,
+-    )
+-
+-    mas(
+-        "ethereal",
+-        "Andrew Grant, Alayan & Laldon",
+-        "12.75",
+-        "https://github.com/AndyGrant/Ethereal",
+-        "Ethereal-12.75",
+-        3392,
+-    )
+-
+     mas("eguzkilore", "Lucas Monge", "1.0", "", "eguzkilore", 1000)
+     mas("eguzki", "Lucas Monge", "1.0", "", "eguzki", 1500)
+ 
+-    mas(
+-        "fractal",
+-        "Visan Alexandru",
+-        "1.0",
+-        "https://github.com/visanalexandru/FracTal-ChessEngine",
+-        "FracTal-1.0",
+-        2010,
+-    )
+-
+-    mas("fruit", "Fabien Letouzey", "2.1", "https://www.fruitchess.com/", "Fruit-2.1", 2784)
+-
+-    cm = mas(
+-        "gambitfruit",
+-        "Ryan Benitez, Thomas Gaksch and Fabien Letouzey",
+-        "1.0 Beta 4bx",
+-        "https://github.com/lazydroid/gambit-fruit",
+-        "gfruit",
+-        2750,
+-    )
+-    cm.name = "Gambit-fruit"
+-
+-    mas(
+-        "gaviota",
+-        "Miguel Ballicora",
+-        "0.84",
+-        "https://sites.google.com/site/gaviotachessengine/Home",
+-        "Gaviota-0.84",
+-        2638,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("glaurung", "Tord RomsTad", "2.2", "https://www.glaurungchess.com/", "Glaurung-2.2", 2765,
+-        nodes_compatible=True)
+-
+-    cm = mas(
+-        "godel",
+-        "Juan Manuel Vazquez",
+-        "7.0",
+-        "https://sites.google.com/site/godelchessengine",
+-        "Godel-7.0",
+-        2979,
+-        nodes_compatible=True,
+-    )
+-    cm.name = "Gödel 7.0"
+-
+-    mas(
+-        "goldfish",
+-        "Bendik Samseth",
+-        "1.13.0",
+-        "https://github.com/bsamseth/Goldfish",
+-        "Goldfish-1.13.0",
+-        2050,
+-        nodes_compatible=True,
+-    )
+-
+-    mas(
+-        "greko",
+-        "Vladimir Medvedev",
+-        "2020.03",
+-        "https://greko.su/index_en.html",
+-        "GreKo-2020.03",
+-        2580,
+-        nodes_compatible=True,
+-    )
+-
+-    mas(
+-        "greko98",
+-        "Vladimir Medvedev",
+-        "9.8",
+-        "https://sourceforge.net/projects/greko",
+-        "GreKo98a",
+-        2500,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("gunborg", "Torbjorn Nilsson", "1.35", "https://github.com/torgnil/gunborg", "Gunborg-1.35", 2086)
+-
+-    mas("hactar", "Jost Triller", "0.9.05", "https://github.com/tsoj/hactar", "Hactar-0.9.0", 1421)
+-
+-    mas(
+-        "igel",
+-        "Volodymyr Shcherbyna",
+-        "3.0.0",
+-        "https://github.com/vshcherbyna/igel/",
+-        "Igel-3.0.10",
+-        3402,
+-        nodes_compatible=True,
+-    )
+-
+     mas("irina", "Lucas Monge", "0.24", "https://github.com/lukasmonk/irina", "irina", 1600)
+ 
+-    mas("jabba", "Richard Allbert", "1.0", "https://jabbachess.blogspot.com/", "Jabba-1.0", 2078)
+-
+-    mas("k2", "Sergey Meus", "0.99", "https://github.com/serg-meus/k2", "K2-0.99", 2704, nodes_compatible=True)
+-
+-    mas(
+-        "laser",
+-        "Jeffrey An and Michael An",
+-        "1.7",
+-        "https://github.com/jeffreyan11/laser-chess-engine",
+-        "Laser-1.17",
+-        3227,
+-    )
+-
+-    mas(
+-        "marvin",
+-        "Martin Danielsson",
+-        "5.0.0",
+-        "https://github.com/bmdanielsson/marvin-chess",
+-        "Marvin-5.0.0",
+-        3112,
+-        nodes_compatible=True,
+-    )
+-
+-    mas(
+-        "monolith",
+-        "Jonas Mayr",
+-        "2.01",
+-        "https://github.com/cimarronOST/Monolith",
+-        "Monolith-2.01",
+-        3003,
+-        nodes_compatible=True,
+-    )
+-
+-    mas(
+-        "monochrome",
+-        "Dan Ravensloft, formerly Matthew Brades (England), Manik Charan (India), George Koskeridis, Robert Taylor",
+-        "",
+-        "https://github.com/cpirc/Monochrome",
+-        "Monochrome",
+-        1601,
+-    )
+-
+-    mas("octochess", "Tim Kosse", "r5190", "https://octochess.org/", "Octochess-r5190", 2771)  # New build
+-
+-    mas("patricia", "Adam Kulju", "4 v2", "https://github.com/Adam-Kulju/Patricia", "patricia_4_v2", 3500)
+-
+-    mas("pawny", "Mincho Georgiev", "1.2", "https://pawny.netii.net/", "Pawny-1.2", 2786)
+-
+-    mas("pigeon", "Stuart Riffle", "1.5.1", "https://github.com/StuartRiffle/pigeon", "Pigeon-1.5.1", 1836)
+-
+-    mas(
+-        "pulse",
+-        "Phokham Nonava",
+-        "1.6.1",
+-        "https://github.com/fluxroot/pulse",
+-        "Pulse-1.6.1",
+-        1615,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("quokka", "Matt Palmer", "2.1", "https://github.com/mattbruv/Quokka", "Quokka-2.1", 1448)  # New build
+-
+-    mas(
+-        "rocinante",
+-        "Antonio Torrecillas",
+-        "2.0",
+-        "https://sites.google.com/site/barajandotrebejos/",
+-        "Rocinante-2.0",
+-        1800,
+-    )
+-
+-    mas(
+-        "rodentii",
+-        "Pawel Koziol",
+-        "0.9.64",
+-        "https://www.pkoziol.cal24.pl/rodent/rodent.htm",
+-        "RodentII-0.9.64",
+-        2912,
+-        nodes_compatible=True,
+-    )
+-
+-    mas(
+-        "shallow-blue",
+-        "Rhys Rustad-Elliott",
+-        "2.0.0",
+-        "https://github.com/GunshipPenguin/shallow-blue",
+-        "Shallow-blue-2.0.0",
+-        1712,
+-    )
+-
+-    mas(
+-        "simplex",
+-        "Antonio Torrecillas",
+-        "0.98",
+-        "https://sites.google.com/site/barajandotrebejos",
+-        "Simplex-0.9.8",
+-        2396,
+-    )
+-
+-    mas("sissa", "Christophe J. Mandin", "2.0", "https://devzero.fr/~mnc/SISSA/fr/index_fr.html", "Sissa-2.0", 1957)
+-
+-    mas("spacedog", "Eric Silverman", "0.97.7", "https://github.com/thorsilver/SpaceDog", "SpaceDog-0.97.7", 2231)
+-
+-    mas("stash", "Morgan Houppin", "29.0", "https://gitlab.com/mhouppin/stash-bot", "Stash-29.0", 3065)
+-
+-    mas(
+-        "supernova",
+-        "Minkai Yang",
+-        "2.3",
+-        "https://github.com/MichaeltheCoder7/Supernova",
+-        "Supernova-2.3",
+-        2646,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("teki", "Manik Charan", "2", "https://github.com/Mk-Chan/Teki", "Teki-2", 2439)
+-
+-    mas("texel", "Peter Österlund", "1.08", "https://github.com/peterosterlund2/texel", "texel64", 3100)
+-
+-    cm = mas(
+-        "toga",
+-        "WHMoweryJr,Thomas Gaksch,Fabien Letouzey",
+-        "deepTogaNPS 1.9.6",
+-        "https://www.computerchess.info/tdbb/phpBB3/viewtopic.php?f=9&t=357",
+-        "DeepToga1.9.6nps",
+-        2843,
+-    )
+-    cm.set_multipv(10, 40)
+-    cm.name = "DeepToga1.9.6nps"
+-
+-    mas(
+-        "tucano",
+-        "Alcides Schulz",
+-        "9.00",
+-        "https://sites.google.com/site/tucanochess",
+-        "Tucano-9.00",
+-        2940,
+-        nodes_compatible=True,
+-    )
+-
+-    mas("tunguska", "Fernando Tenorio", "1.1", "https://github.com/fernandotenorio/Tunguska", "Tunguska-1.1", 2439)
+-
+-    mas("velvet", "Martin Honert", "1.2.0", "https://github.com/mhonert/velvet-chess", "Velvet-1.2.0", 2764)
+-
+-    mas("weiss", "Terje Kirstihagen", "1.2", "https://github.com/TerjeKir/weiss", "Weiss-1.2", 2982)
+-
+-    mas("wowl", "Eric Yip", "1.3.7", "https://github.com/eric-ycw/wowl", "Wowl-1.3.7", 1925, nodes_compatible=True)
+-
+-    mas("wyldchess", "Manik Charan", "1.51", "https://github.com/Mk-Chan/WyldChess", "WyldChess-1.51", 2682)
+-
+-    mas("zappa", "Anthony Cozzie", "1.1", "https://www.acoz.net/zappa/", "Zappa-1.1", 2614, nodes_compatible=True)
+-
+-    mas("zurichess", "Alexandru Mosoi", "1.7.4", "https://bitbucket.org/zurichess/zurichess/", "Zurichess-1.7.4", 2830)
+-
+     return dic_engines
+ 
+ 
+ def li_engines_fixed_elo() -> tuple:
+     return (
+             ("stockfish", 1400, 3100),
+-            ("arasan", 1000, 2600),
+-            ("cheng", 800, 2500),
+-            ("greko", 1600, 2400),
+-            ("texel", 700, 2500),
+             ("eguzki", 1000, 2700),
+-            ("ct800", 1000, 2500),
+     )
+--- a/bin/Code/Books/Books.py
++++ b/bin/Code/Books/Books.py
+@@ -81,7 +81,7 @@
+             bookdef = Code.tbook
+             b = Book("P", os.path.basename(bookdef)[:-4], bookdef, True)
+             self.lista.append(b)
+-        if not ok_rd:
++        if not ok_rd and os.path.isfile(path_rodent):
+             b = Book("P", "Rodent", path_rodent, False)
+             self.lista.append(b)
+ 
+--- a/bin/Code/Competitions/ManagerGrid.py
++++ b/bin/Code/Competitions/ManagerGrid.py
+@@ -35,7 +35,9 @@
+ 
+         for tg, dic_data in saved.items():
+             dic_raw = dic_engines_raw_elo()
+-            dic_engines = dic_data["engines"]
++            # Keep progress against engines that aren't installed
++            dic_engines = {**dic_data.get("engines_unavailable", {}), **dic_data["engines"]}
++            dic_data["engines_unavailable"] = {key: dic for key, dic in dic_engines.items() if key not in dic_raw}
+             dic_new = {}
+             for key_eng in dic_raw:
+                 max_elo = dic_raw[key_eng]["max_elo"]
+--- a/bin/Code/Engines/SelectEngines.py
++++ b/bin/Code/Engines/SelectEngines.py
+@@ -162,6 +162,8 @@
+ 
+ 
+ def gen_engines_rodent():
++    if "rodentii" not in Code.configuration.engines.dic_engines():
++        return {}
+     cmbase = Code.configuration.engines.search("rodentii")
+     path_personalities = Util.opj(os.path.dirname(cmbase.path_exe), "personalities")
+     path_ini = Util.opj(path_personalities, "personalities.ini")
+@@ -347,14 +349,15 @@
+                 submenu_elo.opcion(cm, texto, icono)
+             submenu_elo.separador()
+ 
+-        menu.separador()
+-        submenu = menu.submenu(dnames[ENG_RODENT], self.dict_icons[ENG_RODENT])
+-        for group, dict_engs in self.dict_rodent.items():
+-            submenu_submenu = submenu.submenu(group, rc.otro())
+-            for name, cm in dict_engs.items():
+-                submenu_submenu.opcion(cm, cm.menu, rp.otro())
+-                submenu_submenu.separador()
+-            submenu.separador()
++        if self.dict_rodent:
++            menu.separador()
++            submenu = menu.submenu(dnames[ENG_RODENT], self.dict_icons[ENG_RODENT])
++            for group, dict_engs in self.dict_rodent.items():
++                submenu_submenu = submenu.submenu(group, rc.otro())
++                for name, cm in dict_engs.items():
++                    submenu_submenu.opcion(cm, cm.menu, rp.otro())
++                    submenu_submenu.separador()
++                submenu.separador()
+ 
+         menu.separador()
+         menu1 = menu.submenu(dnames[ENG_IRINA], Iconos.RivalesMP())
+--- a/bin/Code/Kibitzers/WindowKibitzers.py
++++ b/bin/Code/Kibitzers/WindowKibitzers.py
+@@ -277,7 +277,7 @@
+                 si_gaviota = False
+             elif kib.tipo == KIB_INDEXES:
+                 si_index = False
+-        if si_index:
++        if si_index and "rodentii" in Code.configuration.engines.dic_engines():
+             menu.opcion(("index", None), f"{_('Indexes')} - RodentII", Iconos.Camara())
+             menu.separador()
+         if si_gaviota:
diff --git a/pkgs/by-name/lu/lucaschess/tests.nix b/pkgs/by-name/lu/lucaschess/tests.nix
new file mode 100644
index 000000000000..00853c10bf6a
--- /dev/null
+++ b/pkgs/by-name/lu/lucaschess/tests.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  runCommand,
+  lucaschess,
+}:
+
+runCommand "lucaschess-tests"
+  {
+    meta.timeout = 120;
+  }
+  ''
+    export HOME=$TMPDIR LUCASCHESS_HOME=$TMPDIR/lucaschess PYTHONDONTWRITEBYTECODE=1
+
+    # Only checks that the launcher starts LucasR.py, which exits before importing Code
+    ${lib.getExe lucaschess} -healthcheck
+
+    engines=${lucaschess}/share/lucaschess/bin/OS/linux/Engines
+    for engine in irina/irina eguzki/eguzki eguzkilore/eguzkilore stockfish/stockfish; do
+      if ! (printf 'uci\nisready\n'; sleep 2; echo quit) | timeout 20 $engines/$engine | grep -q readyok; then
+        echo "$engine did not answer isready"
+        exit 1
+      fi
+    done
+
+    # isready comes before lc0 loads the weights, a move needs them
+    if ! (cd $engines/maia && (printf 'uci\nsetoption name WeightsFile value maia-1100.pb.gz\nposition startpos\ngo nodes 1\n'; sleep 5; echo quit) | timeout 20 ./lc0 | grep -q '^bestmove'); then
+      echo "maia did not play a move"
+      exit 1
+    fi
+
+    # These would leak into the engines
+    for var in PYTHONPATH PYTHONOPTIMIZE; do
+      if grep -q "$var" ${lib.getExe lucaschess}; then
+        echo "the launcher sets $var"
+        exit 1
+      fi
+    done
+
+    export QT_QPA_PLATFORM=offscreen
+    cd ${lucaschess}/share/lucaschess/bin
+    ${lucaschess.pythonEnv.interpreter} -O -c '
+    import builtins, sys, types
+    builtins._ = lambda s: s
+    import Code, FasterCode, OSEngines
+    import Code.Main.Init, Code.Procesador
+
+    FasterCode.set_init_fen()
+    if len(FasterCode.get_exmoves()) != 20:
+        sys.exit("FasterCode: wrong number of legal moves from the start position")
+
+    Code.configuration = types.SimpleNamespace(x_maia_nodes_exponential=False)
+    keys = sorted(OSEngines.read_engines(Code.folder_engines))
+    expected = ["eguzki", "eguzkilore", "irina"] + [f"maia-{n}" for n in (*range(1100, 2000, 100), 2200)] + ["stockfish"]
+    if keys != expected:
+        sys.exit(f"registered engines {keys}, expected {expected}")
+    '
+
+    touch $out
+  ''
