From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] throttled: 0.11 -> 0.12.2
Date: Fri, 24 Jul 2026 12:25:28 +0000
Message-ID: <545221.patch.066568cb8719@nixpkgs.nixlore.dev>
In-Reply-To: <545221@nixpkgs.nixlore.dev>
References: <545221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545221/commits/066568cb8719fc7df57ed42bad040a71ddc49c36
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use dbus-fast and install import-only helpers in site-packages. Preserve the service configuration argument and check the installed version without generating timestamp-dependent bytecode.

Assisted-by: Claude Code (Claude Fable 5)
Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/th/throttled/package.nix | 46 ++++++++++++---------------
 1 file changed, 21 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/th/throttled/package.nix b/pkgs/by-name/th/throttled/package.nix
index 4d8736e28d0c..216073bde8c3 100644
--- a/pkgs/by-name/th/throttled/package.nix
+++ b/pkgs/by-name/th/throttled/package.nix
@@ -2,63 +2,59 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gobject-introspection,
   python3Packages,
   pciutils,
-  wrapGAppsNoGuiHook,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throttled";
-  version = "0.11";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "erpalma";
     repo = "throttled";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+3ktDkr5hvOfHcch4+mjgJqcuw24UgWTkJqTyDQumyk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hwnJO9KEDOizpGcb9NYHYHoEEHKa3PkLt76cKpwgEUs=";
   };
 
-  nativeBuildInputs = [
-    gobject-introspection
-    python3Packages.wrapPython
-    wrapGAppsNoGuiHook
-  ];
+  nativeBuildInputs = [ python3Packages.wrapPython ];
 
-  pythonPath = with python3Packages; [
-    configparser
-    dbus-python
-    pygobject3
-  ];
+  pythonPath = [ python3Packages.dbus-fast ];
 
-  # The upstream unit both assumes the install location, and tries to run in a virtualenv
+  # The upstream unit assumes the /opt/throttled venv install location
   postPatch = ''
-    sed -e 's|ExecStart=.*|ExecStart=${placeholder "out"}/bin/throttled.py|' -i systemd/throttled.service
+    substituteInPlace systemd/throttled.service \
+      --replace-fail '/opt/throttled/venv/bin/throttled' \
+      '${placeholder "out"}/bin/throttled.py'
 
-    substituteInPlace throttled.py --replace "'setpci'" "'${pciutils}/bin/setpci'"
+    substituteInPlace throttled.py --replace-fail "'setpci'" "'${lib.getExe' pciutils "setpci"}'"
   '';
 
   installPhase = ''
     runHook preInstall
+
     install -D -m755 -t $out/bin throttled.py
-    install -D -t $out/bin throttled.py mmio.py
+    install -D -m644 -t $out/${python3Packages.python.sitePackages} mmio.py throttled_version.py
     install -D -m644 -t $out/etc etc/*
     install -D -m644 -t $out/lib/systemd/system systemd/*
-    runHook postInstall
-  '';
 
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    runHook postInstall
   '';
 
   postFixup = "wrapPythonPrograms";
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  env.PYTHONDONTWRITEBYTECODE = "1";
+  versionCheckKeepEnvironment = "PYTHONDONTWRITEBYTECODE";
+
   meta = {
     description = "Fix for Intel CPU throttling issues";
     homepage = "https://github.com/erpalma/throttled";
+    changelog = "https://github.com/erpalma/throttled/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    mainProgram = "throttled.py";
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
   };
