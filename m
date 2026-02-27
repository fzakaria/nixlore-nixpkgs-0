From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] unittcms: init at 1.0.0-beta.27
Date: Fri, 27 Feb 2026 08:36:56 +0000
Message-ID: <494637.patch.51d6794b1116@nixpkgs.nixlore.dev>
In-Reply-To: <494637@nixpkgs.nixlore.dev>
References: <494637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494637/commits/51d6794b11167264d2a4e159195ed8a149be8710
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unittcms/backend/default.nix  | 60 +++++++++++++
 .../un/unittcms/backend/unittcms-sequelize.sh | 10 +++
 pkgs/by-name/un/unittcms/frontend/default.nix | 90 +++++++++++++++++++
 .../un/unittcms/frontend/localfont.patch      | 21 +++++
 pkgs/by-name/un/unittcms/package.nix          | 83 +++++++++++++++++
 5 files changed, 264 insertions(+)
 create mode 100644 pkgs/by-name/un/unittcms/backend/default.nix
 create mode 100644 pkgs/by-name/un/unittcms/backend/unittcms-sequelize.sh
 create mode 100644 pkgs/by-name/un/unittcms/frontend/default.nix
 create mode 100644 pkgs/by-name/un/unittcms/frontend/localfont.patch
 create mode 100644 pkgs/by-name/un/unittcms/package.nix

diff --git a/pkgs/by-name/un/unittcms/backend/default.nix b/pkgs/by-name/un/unittcms/backend/default.nix
new file mode 100644
index 000000000000..eba41d5ce33d
--- /dev/null
+++ b/pkgs/by-name/un/unittcms/backend/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildNpmPackage,
+  makeBinaryWrapper,
+  nodejs_22,
+  pname,
+  version,
+  src,
+  defaultNodeEnv ? "production",
+  defaultBackendPort ? 8001,
+  defaultFrontendOrigin ? "http://localhost:8000",
+  defaultSecretKey ? "",
+}:
+let
+  nodejs = nodejs_22;
+in
+buildNpmPackage {
+  pname = "${pname}-backend";
+  inherit version nodejs;
+
+  src = "${src}/backend";
+
+  npmDepsHash = "sha256-0ckmbzEw0UrlEisrn5Y5cygk3DM+S7r8K19bAzrZbrU=";
+
+  postPatch = ''
+    # Patch state directory to be $PWD
+    for f in $(find . -name "*.js" -type f -not -path "./node_modules/*"); do
+      substituteInPlace "$f" \
+        --replace-quiet 'path.join(__dirname,' 'path.resolve(__dirname,' \
+        --replace-quiet "path.resolve(__dirname, '../../" "path.resolve('" \
+        --replace-quiet "path.resolve(__dirname, '../" "path.resolve('" \
+        --replace-quiet "path.resolve(__dirname, '" "path.resolve('"
+    done
+  '';
+
+  dontNpmBuild = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    makeWrapper ${lib.getExe nodejs} $out/bin/unittcms-backend \
+      --add-flags $out/lib/node_modules/unittcms-backend/index.js \
+      --set-default NODE_ENV "${defaultNodeEnv}" \
+      --set-default PORT ${toString defaultBackendPort} \
+      --set-default FRONTEND_ORIGIN "${defaultFrontendOrigin}" \
+      --set-default SECRET_KEY "${defaultSecretKey}"
+
+    export defaultNodeEnv="${defaultNodeEnv}"
+    substituteAll "${./unittcms-sequelize.sh}" "$out/bin/unittcms-sequelize"
+    chmod +x "$out/bin/unittcms-sequelize"
+  '';
+
+  meta = {
+    description = "Backend of UnitTCMS, an open source test case management system designed for self-hosted use";
+    homepage = "https://www.unittcms.org/";
+    mainProgram = "unittcms-backend";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ RadxaYuntian ];
+  };
+}
diff --git a/pkgs/by-name/un/unittcms/backend/unittcms-sequelize.sh b/pkgs/by-name/un/unittcms/backend/unittcms-sequelize.sh
new file mode 100644
index 000000000000..d63d80a62a44
--- /dev/null
+++ b/pkgs/by-name/un/unittcms/backend/unittcms-sequelize.sh
@@ -0,0 +1,10 @@
+#! @shell@ -e
+
+export STATE_DIR="${STATE_DIR-/var/lib/unittcms}"
+export NODE_ENV="${NODE_ENV-@defaultNodeEnv@}"
+
+ln -sf @out@/lib/node_modules/unittcms-backend/{config,migrations,node_modules,models} "$STATE_DIR"
+
+pushd "$STATE_DIR" > /dev/null
+@nodejs@/bin/npx sequelize-cli "$@"
+popd > /dev/null
diff --git a/pkgs/by-name/un/unittcms/frontend/default.nix b/pkgs/by-name/un/unittcms/frontend/default.nix
new file mode 100644
index 000000000000..5497dd891a5f
--- /dev/null
+++ b/pkgs/by-name/un/unittcms/frontend/default.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  buildNpmPackage,
+  makeBinaryWrapper,
+  nodejs_22,
+  inter,
+  fira-code,
+  pname,
+  version,
+  src,
+  # This is a app can only be used in a browser and starts a web server only accessible at
+  # localhost/127.0.0.1 from the local computer at the given port.
+  defaultHostname ? "localhost",
+  defaultFrontendPort ? 8000,
+  defaultBackendOrigin ? "/api",
+  defaultIsDemo ? "false",
+}:
+let
+  nodejs = nodejs_22;
+in
+buildNpmPackage {
+  pname = "${pname}-frontend";
+  inherit version nodejs;
+
+  src = "${src}/frontend";
+
+  npmDepsHash = "sha256-7XlTUKVrjzZ4+lcePyBGxncU2R6Fgy817flHJKJmqfU=";
+
+  # The following nextjs packaging is largely based on nextjs-ollama-llm-ui
+
+  patches = [
+    # nextjs tries to download google fonts from the internet during buildPhase and fails in Nix sandbox.
+    # We patch the code to expect local fonts that we load from Nixpkgs in preBuild phase.
+    ./localfont.patch
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  preBuild = ''
+    # We have to pass and bake in the variables into the package
+    echo "NEXT_PUBLIC_BACKEND_ORIGIN=${defaultBackendOrigin}" > .env
+    echo "NEXT_PUBLIC_IS_DEMO=${defaultIsDemo}" >> .env
+
+    # Replace the googleapis.com fonts with local copies from nixpkgs
+    cp "${inter}/share/fonts/truetype/InterVariable.ttf" \
+       "${fira-code}/share/fonts/truetype/FiraCode-VF.ttf" \
+       config/
+  '';
+
+  postBuild = ''
+    # Add a shebang to the server js file, then patch the shebang to use a nixpkgs nodejs binary.
+    sed -i '1s|^|#!/usr/bin/env node\n|' .next/standalone/server.js
+    patchShebangs .next/standalone/server.js
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{share,bin}
+
+    cp -r .next/standalone $out/share/homepage/
+    cp -r public $out/share/homepage/public
+
+    mkdir -p $out/share/homepage/.next
+    cp -r .next/static $out/share/homepage/.next/static
+
+    # https://github.com/vercel/next.js/discussions/58864
+    ln -s /var/cache/unittcms $out/share/homepage/.next/cache
+    # also provide a environment variable to override the cache directory
+    substituteInPlace $out/share/homepage/node_modules/next/dist/server/image-optimizer.js \
+        --replace '_path.join)(distDir,' '_path.join)(process.env["NEXT_CACHE_DIR"] || distDir,'
+
+    chmod +x $out/share/homepage/server.js
+
+    # we set a default port to support "nix run ..."
+    makeWrapper $out/share/homepage/server.js $out/bin/unittcms-frontend \
+      --set-default PORT "${toString defaultFrontendPort}" \
+      --set-default HOSTNAME "${defaultHostname}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Frontend of UnitTCMS, an open source test case management system designed for self-hosted use";
+    homepage = "https://www.unittcms.org/";
+    mainProgram = "unittcms-frontend";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ RadxaYuntian ];
+  };
+}
diff --git a/pkgs/by-name/un/unittcms/frontend/localfont.patch b/pkgs/by-name/un/unittcms/frontend/localfont.patch
new file mode 100644
index 000000000000..9f0d4a0e1b8a
--- /dev/null
+++ b/pkgs/by-name/un/unittcms/frontend/localfont.patch
@@ -0,0 +1,21 @@
+diff --git a/config/fonts.ts b/config/fonts.ts
+index ebf5336..e13fcf3 100644
+--- a/config/fonts.ts
++++ b/config/fonts.ts
+@@ -1,11 +1,11 @@
+-import { Fira_Code as FontMono, Inter as FontSans } from 'next/font/google';
++import localFont from "next/font/local";
+ 
+-export const fontSans = FontSans({
+-  subsets: ['latin'],
++export const fontSans = localFont({
++  src: 'InterVariable.ttf',
+   variable: '--font-sans',
+ });
+ 
+-export const fontMono = FontMono({
+-  subsets: ['latin'],
++export const fontMono = localFont({
++  src: 'FiraCode-VF.ttf',
+   variable: '--font-mono',
+ });
diff --git a/pkgs/by-name/un/unittcms/package.nix b/pkgs/by-name/un/unittcms/package.nix
new file mode 100644
index 000000000000..c1326926d1eb
--- /dev/null
+++ b/pkgs/by-name/un/unittcms/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenvNoCC,
+  callPackage,
+  fetchFromGitHub,
+  nixosTests,
+  nix-update-script,
+  # default backend settings
+  defaultNodeEnv ? "production",
+  defaultBackendPort ? 8001,
+  defaultFrontendOrigin ? "http://${defaultHostname}:${toString defaultFrontendPort}",
+  defaultSecretKey ? "",
+  # default frontend settings
+  defaultHostname ? "localhost",
+  defaultFrontendPort ? 8000,
+  defaultBackendOrigin ? "/api",
+  defaultIsDemo ? "false",
+}:
+
+let
+  pname = "unittcms";
+  version = "1.0.0-beta.27";
+
+  src = fetchFromGitHub {
+    owner = "kimatata";
+    repo = "unittcms";
+    tag = "v${version}";
+    hash = "sha256-h+bAxFB25Hk20WvHus7NPUFwKw+s+JynUSJyf0UtlP8=";
+  };
+
+  backend = callPackage ./backend {
+    inherit
+      pname
+      version
+      src
+      defaultNodeEnv
+      defaultBackendPort
+      defaultFrontendOrigin
+      defaultSecretKey
+      ;
+  };
+  frontend = callPackage ./frontend {
+    inherit
+      pname
+      version
+      src
+      defaultHostname
+      defaultFrontendPort
+      defaultBackendOrigin
+      defaultIsDemo
+      ;
+  };
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version;
+
+  dontUnpack = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    ln -s ${backend}/bin/* ${frontend}/bin/* $out/bin/
+    ln -s ${backend}/lib ${frontend}/share $out
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) unittcms;
+    };
+  };
+
+  meta = {
+    description = "Open source test case management system designed for self-hosted use";
+    homepage = "https://www.unittcms.org/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ RadxaYuntian ];
+  };
+}
