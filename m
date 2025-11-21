From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zork1: init at 0-unstable-2025-11-20
Date: Fri, 21 Nov 2025 21:03:04 +0000
Message-ID: <463858.patch.bc228de50bdc@nixpkgs.nixlore.dev>
In-Reply-To: <463858@nixpkgs.nixlore.dev>
References: <463858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463858/commits/bc228de50bdcef4013d7f45a31ef8de313fd01d7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/zo/zork1/data.nix    | 45 +++++++++++++++++++++++++++++++
 pkgs/by-name/zo/zork1/package.nix | 25 +++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/zo/zork1/data.nix
 create mode 100644 pkgs/by-name/zo/zork1/package.nix

diff --git a/pkgs/by-name/zo/zork1/data.nix b/pkgs/by-name/zo/zork1/data.nix
new file mode 100644
index 000000000000..1439ce6df064
--- /dev/null
+++ b/pkgs/by-name/zo/zork1/data.nix
@@ -0,0 +1,45 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  zilf,
+}:
+stdenv.mkDerivation {
+  pname = "zork1-data";
+  version = "0-unstable-2025-11-20";
+
+  src = fetchFromGitHub {
+    owner = "historicalsource";
+    repo = "zork1";
+    rev = "97b7b3d68c075dd9af7da499c3e9690ada3471fd";
+    hash = "sha256-zaSNTBTaRpnTzWOqwcqO8xxD4H2SbJTCwL//+xgP5kE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  nativeBuildInputs = [ zilf ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    zilf build zork1.zil zork1.z3
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 zork1.z3 $out/share/games/zork1.z3
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "1980 interactive fiction game written by Marc Blank, Dave Lebling, Bruce Daniels and Tim Anderson and published by Infocom";
+    homepage = "https://github.com/historicalsource/zork1";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/zo/zork1/package.nix b/pkgs/by-name/zo/zork1/package.nix
new file mode 100644
index 000000000000..6f209b56b8b9
--- /dev/null
+++ b/pkgs/by-name/zo/zork1/package.nix
@@ -0,0 +1,25 @@
+{
+  writeTextFile,
+  lib,
+  frotz,
+  callPackage,
+  interpreter ? frotz,
+}:
+let
+  data = callPackage ./data.nix { };
+in
+writeTextFile {
+  name = "zork1-${data.version}";
+
+  text = ''
+    ${lib.getExe interpreter} $@ ${data}/share/games/zork1.z3
+  '';
+
+  destination = "/bin/zork1";
+  executable = true;
+  passthru = { inherit data; };
+
+  meta = data.meta // {
+    mainProgram = "zork1";
+  };
+}
