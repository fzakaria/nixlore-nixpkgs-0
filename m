From: "Abdullah Imad" <me@imad.nyc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoapp: init at 3.0.4
Date: Fri, 06 Feb 2026 21:25:34 +0000
Message-ID: <487758.patch.3351df3df499@nixpkgs.nixlore.dev>
In-Reply-To: <487758@nixpkgs.nixlore.dev>
References: <487758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487758/commits/3351df3df4992334f913a980999f52edb11f71b4
X-GitHub-Login: imadnyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OctoApp is a companion service for Klipper/Moonraker that provides push
notifications, remote monitoring, and AI-powered print failure detection
via the OctoApp mobile app.
---
 pkgs/by-name/oc/octoapp/package.nix | 108 ++++++++++++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/oc/octoapp/package.nix

diff --git a/pkgs/by-name/oc/octoapp/package.nix b/pkgs/by-name/oc/octoapp/package.nix
new file mode 100644
index 000000000000..97970a4345d3
--- /dev/null
+++ b/pkgs/by-name/oc/octoapp/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchPypi,
+  python3,
+  makeWrapper,
+  nixosTests,
+}:
+
+let
+  octowebsocket-client = python3.pkgs.buildPythonPackage rec {
+    pname = "octowebsocket-client";
+    version = "1.8.3";
+    format = "setuptools";
+
+    src = fetchPypi {
+      pname = "octowebsocket_client";
+      inherit version;
+      hash = "sha256-3oW25Mg1tm/N7D9qjHI7+6E3jR6bIWqYjqyvDyqP0jA=";
+    };
+
+    doCheck = false;
+
+    meta = {
+      description = "WebSocket client fork for OctoApp with CPU optimizations";
+      homepage = "https://github.com/OctoEverywhere/octowebsocket-client";
+      license = lib.licenses.asl20;
+    };
+  };
+
+  octoflatbuffers = python3.pkgs.buildPythonPackage rec {
+    pname = "octoflatbuffers";
+    version = "24.3.27";
+    format = "setuptools";
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-5l3eWw73ZmWlek0JsYeZEiOTEuogPICF/THXzE4LFN4=";
+    };
+
+    doCheck = false;
+
+    meta = {
+      description = "FlatBuffers serialization fork for OctoApp";
+      homepage = "https://pypi.org/project/octoflatbuffers/";
+      license = lib.licenses.asl20;
+    };
+  };
+
+  pythonEnv = python3.withPackages (ps: [
+    octowebsocket-client
+    octoflatbuffers
+    ps.requests
+    ps.pillow
+    ps.certifi
+    ps.rsa
+    ps.dnspython
+    ps.httpx
+    ps.urllib3
+    ps.typing-extensions
+    ps.configparser
+    ps.qrcode
+    ps.pycryptodome
+  ]);
+in
+stdenvNoCC.mkDerivation {
+  pname = "octoapp";
+  version = "3.0.4";
+
+  src = fetchFromGitHub {
+    owner = "crysxd";
+    repo = "OctoApp-Plugin";
+    rev = "17dfd704160be61d0a53bf3ad3e366d376bb3cd6";
+    hash = "sha256-pX0F5tPAbCsMP583WQux6xwRuI0Xy/Ch225G/TqWOlk=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/octoapp
+    cp -r moonraker_octoapp $out/lib/octoapp/
+    cp -r octoapp $out/lib/octoapp/
+    cp -r linux_host $out/lib/octoapp/
+
+    mkdir -p $out/bin
+    makeWrapper ${pythonEnv}/bin/python3 $out/bin/octoapp \
+      --add-flags "-m moonraker_octoapp" \
+      --set PYTHONPATH "$out/lib/octoapp"
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) octoapp;
+  };
+
+  meta = {
+    description = "Companion service for Klipper/Moonraker providing push notifications and remote monitoring via the OctoApp mobile app";
+    homepage = "https://github.com/crysxd/OctoApp-Plugin";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ imadnyc ];
+    platforms = lib.platforms.linux;
+    mainProgram = "octoapp";
+  };
+}
