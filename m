From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-scriba: init at 0.4.1
Date: Thu, 22 Oct 2026 13:45:45 +0000
Message-ID: <577376.patch.c0cd9aa0d7a7@nixpkgs.nixlore.dev>
In-Reply-To: <577376@nixpkgs.nixlore.dev>
References: <577376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577376/commits/c0cd9aa0d7a75c89de16c75d6c53b2ba2dc7ba48
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Structured logging framework for GNU Guile.
---
 pkgs/by-name/gu/guile-scriba/package.nix | 68 ++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-scriba/package.nix

diff --git a/pkgs/by-name/gu/guile-scriba/package.nix b/pkgs/by-name/gu/guile-scriba/package.nix
new file mode 100644
index 000000000000..7441b6676e47
--- /dev/null
+++ b/pkgs/by-name/gu/guile-scriba/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  guile-json,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-scriba";
+  version = "0.4.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "scriba";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-RANg0gtwpKZT48QCtTn5QnVbkZSb6Xe6mD078FQT6IQ=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    guile
+  ];
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    guile-json
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    siteDir=$out/${guile.siteDir}
+    install -d "$siteDir"
+    cp -R src/. "$siteDir"/
+
+    export GUILE_AUTO_COMPILE=0
+    export GUILE_LOAD_PATH="$siteDir''${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
+
+    find src -name '*.scm' | while IFS= read -r file; do
+      rel="''${file#src/}"
+      guild compile -o "$siteDir/''${rel%.scm}.go" "$file"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  guileImportsCheck = [
+    "scriba scriba"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/scriba";
+    description = "Structured logging framework for GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
