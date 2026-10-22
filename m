From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-bewaking: init at 0.4.2
Date: Thu, 22 Oct 2026 13:46:15 +0000
Message-ID: <577385.patch.e0a2bee71651@nixpkgs.nixlore.dev>
In-Reply-To: <577385@nixpkgs.nixlore.dev>
References: <577385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577385/commits/e0a2bee71651762019722194f43ee2ddc7e99998
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Authentication and authorization library for GNU Guile.
---
 pkgs/by-name/gu/guile-bewaking/package.nix | 70 ++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-bewaking/package.nix

diff --git a/pkgs/by-name/gu/guile-bewaking/package.nix b/pkgs/by-name/gu/guile-bewaking/package.nix
new file mode 100644
index 000000000000..811a576308eb
--- /dev/null
+++ b/pkgs/by-name/gu/guile-bewaking/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  guile-uuid,
+  guile-gcrypt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-bewaking";
+  version = "0.4.2";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "bewaking";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dSRvPeDR1luPfyjL4F1jMDkt5Dnb9HavD/km8p0qL8M=";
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
+    guile-uuid
+    guile-gcrypt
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
+    "bewaking bewaking"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/bewaking";
+    description = "Authentication and authorization library for GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
