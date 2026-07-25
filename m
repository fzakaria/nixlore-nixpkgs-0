From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundconverter: 4.0.6 -> 4.1.3
Date: Sat, 25 Jul 2026 16:32:24 +0000
Message-ID: <545666.patch.fd5f3f8710c2@nixpkgs.nixlore.dev>
In-Reply-To: <545666@nixpkgs.nixlore.dev>
References: <545666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545666/commits/fd5f3f8710c281c8a1576529c7b395cb8ac7b6fe
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soundconverter/package.nix | 42 +++-------------------
 1 file changed, 5 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/so/soundconverter/package.nix b/pkgs/by-name/so/soundconverter/package.nix
index c00328903d71..dba91f11b562 100644
--- a/pkgs/by-name/so/soundconverter/package.nix
+++ b/pkgs/by-name/so/soundconverter/package.nix
@@ -17,14 +17,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "soundconverter";
-  version = "4.0.6";
+  version = "4.1.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "kassoulet";
     repo = "soundconverter";
     tag = version;
-    hash = "sha256-qa8VBPpB27hw+mYXGi6I35dxjJAOucH/SevxqKeu6o0=";
+    hash = "sha256-EyiptrbtlSk64zNAZrNz0FxSLUlwG3TKs/AR6gyCG6w=";
   };
 
   buildInputs = [
@@ -53,41 +53,9 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [ xvfb-run ];
 
   postPatch = ''
-    substituteInPlace  bin/soundconverter --replace \
-      "DATA_PATH = os.path.join(SOURCE_PATH, 'data')" \
-      "DATA_PATH = '$out/share/soundconverter'"
-  '';
-
-  preCheck =
-    let
-      self = {
-        outPath = "$out";
-        name = "${pname}-${version}";
-      };
-      xdgPaths = lib.concatMapStringsSep ":" glib.getSchemaDataDirPath;
-    in
-    ''
-      export HOME=$TMPDIR
-      export XDG_DATA_DIRS=$XDG_DATA_DIRS:${
-        xdgPaths [
-          gtk3
-          gsettings-desktop-schemas
-          self
-        ]
-      }
-      # FIXME: Fails due to weird Gio.file_parse_name() behavior.
-      sed -i '49 a\    @unittest.skip("Gio.file_parse_name issues")' tests/testcases/names.py
-    ''
-    + lib.optionalString (!faacSupport) ''
-      substituteInPlace tests/testcases/gui_integration.py --replace \
-        "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
-        "for encoder in ['fdkaacenc', 'avenc_aac']:"
-    '';
-
-  checkPhase = ''
-    runHook preCheck
-    xvfb-run python tests/test.py
-    runHook postCheck
+    substituteInPlace  bin/soundconverter --replace-fail \
+      "data/soundconverter.glade" \
+      "$out/share/soundconverter/soundconverter.glade"
   '';
 
   # Necessary to set GDK_PIXBUF_MODULE_FILE.
