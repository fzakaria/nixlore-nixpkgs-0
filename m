From: "hetraeus" <fulmare90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] morphe-cli: init at 1.9.0
Date: Tue, 03 Feb 2026 18:14:43 +0000
Message-ID: <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
In-Reply-To: <486632@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632/commits/74b4365a2d17516e9ea8d4a1889e1e5dbe83f6f5
X-GitHub-Login: hetraeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/morphe-cli/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/mo/morphe-cli/package.nix

diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix
new file mode 100644
index 000000000000..e43ccad90091
--- /dev/null
+++ b/pkgs/by-name/mo/morphe-cli/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre,
+  libGL,
+  unzip,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttr: {
+  pname = "morphe-cli";
+  version = "1.9.0";
+
+  src = fetchurl {
+    url = "https://github.com/MorpheApp/morphe-cli/releases/download/v${finalAttr.version}/morphe-cli-${finalAttr.version}-all.jar";
+    hash = "sha256-cHxWaqqEqMY6Log6ccsep/VeHjwIjEJs0Gss0fl9Pmk=";
+  };
+
+  __structuredAttrs = true;
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    jre
+    libGL
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$prefix/bin" "$out/share/doc/morphe-cli" "$out/share/morphe-cli"
+    install -Dm644 "$src" $out/share/morphe-cli.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/morphe-cli \
+      --add-flags "-jar $out/share/morphe-cli.jar" \
+      --prefix PATH : "${lib.makeBinPath [ ]}" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
+
+    unzip -p "$src" NOTICE > "$out/share/doc/morphe-cli/NOTICE"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command-line application that uses Morphe Patcher to patch Android apps";
+    homepage = "https://github.com/MorpheApp/morphe-cli";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    maintainers = [ lib.maintainers.hetraeus ];
+    mainProgram = "morphe-cli";
+  };
+})
