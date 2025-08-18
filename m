From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_17/26]_libsForQt5.qtwebengine:_backport_upstream_patch_f?= =?utf-8?q?or_gperf_=E2=89=A5_3.2?=
Date: Mon, 18 Aug 2025 05:48:19 +0000
Message-ID: <434642.patch.6774d062fe84@nixpkgs.nixlore.dev>
In-Reply-To: <434642@nixpkgs.nixlore.dev>
References: <434642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434642/commits/6774d062fe8418d00385b284a0b9c50ffd58330f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-5/modules/qtwebengine-gperf-3.2.patch  | 25 +++++++++++++++++++
 .../libraries/qt-5/modules/qtwebengine.nix    |  3 +++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/libraries/qt-5/modules/qtwebengine-gperf-3.2.patch

diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine-gperf-3.2.patch b/pkgs/development/libraries/qt-5/modules/qtwebengine-gperf-3.2.patch
new file mode 100644
index 000000000000..f80c831361ab
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine-gperf-3.2.patch
@@ -0,0 +1,25 @@
+Backported from: <https://github.com/chromium/chromium/commit/f8f21fb4aa01f75acbb12abf5ea8c263c6817141.patch>
+Original author: Daniel Richard G <iskunk@gmail.com>
+
+diff --git a/src/3rdparty/chromium/third_party/blink/renderer/build/scripts/gperf.py b/src/3rdparty/chromium/third_party/blink/renderer/build/scripts/gperf.py
+index 5ee4905..6c500a0 100644
+--- a/src/3rdparty/chromium/third_party/blink/renderer/build/scripts/gperf.py
++++ b/src/3rdparty/chromium/third_party/blink/renderer/build/scripts/gperf.py
+@@ -36,10 +36,13 @@ def generate_gperf(gperf_path, gperf_input, gperf_args):
+         # https://savannah.gnu.org/bugs/index.php?53028
+         gperf_output = re.sub(r'\bregister ', '', gperf_output)
+         # -Wimplicit-fallthrough needs an explicit fallthrough statement,
+-        # so replace gperf's /*FALLTHROUGH*/ comment with the statement.
+-        # https://savannah.gnu.org/bugs/index.php?53029
+-        gperf_output = gperf_output.replace('/*FALLTHROUGH*/',
+-                                            '  FALLTHROUGH;')
++        # so replace gperf 3.1's /*FALLTHROUGH*/ comment with the statement.
++        # https://savannah.gnu.org/bugs/index.php?53029 (fixed in 3.2)
++        if re.search(
++                r'/\* C\+\+ code produced by gperf version 3\.[01](\.\d+)? \*/',
++                gperf_output):
++            gperf_output = gperf_output.replace('/*FALLTHROUGH*/',
++                                                '  [[fallthrough]];')
+         # -Wpointer-to-int-cast warns about casting pointers to smaller ints
+         # Replace {(int)(long)&(foo), bar} with
+         # {static_cast<int>(reinterpret_cast<uintptr_t>(&(foo)), bar}
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 93fd45a65d14..75c8eb7d19b9 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -219,6 +219,9 @@ qtModule (
         hash = "sha256-DcAYOV9b30ogPCiedvQimEmiZpUJquk5j6WLjJxR54U=";
         extraPrefix = "";
       })
+
+      # Fix the build with gperf ≥ 3.2 and Clang 19.
+      ./qtwebengine-gperf-3.2.patch
     ];
 
     postPatch = ''
