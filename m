From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-uuid: init at 0.9.1
Date: Thu, 22 Oct 2026 13:45:42 +0000
Message-ID: <577375.patch.936a650fa7ca@nixpkgs.nixlore.dev>
In-Reply-To: <577375@nixpkgs.nixlore.dev>
References: <577375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577375/commits/936a650fa7ca1133e527a058c0a819b3c35e2551
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UUID generation and manipulation library for GNU Guile.
---
 pkgs/by-name/gu/guile-uuid/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-uuid/package.nix

diff --git a/pkgs/by-name/gu/guile-uuid/package.nix b/pkgs/by-name/gu/guile-uuid/package.nix
new file mode 100644
index 000000000000..e5487f78c1b3
--- /dev/null
+++ b/pkgs/by-name/gu/guile-uuid/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  guile-gcrypt,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-uuid";
+  version = "0.9.1";
+
+  src = fetchFromCodeberg {
+    owner = "elb";
+    repo = "guile-uuid";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bb+oh21dWoYyYYdpZdCJ7bvd4run7nQFYF9VqT9S/wU=";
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
+  propagatedBuildInputs = [
+    guile-gcrypt
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    siteDir=$out/${guile.siteDir}
+    install -d "$siteDir"
+    cp -R uuid "$siteDir"/
+
+    export GUILE_AUTO_COMPILE=0
+    export GUILE_LOAD_PATH="$siteDir''${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
+
+    find uuid -name '*.scm' | while IFS= read -r file; do
+      guild compile -o "$siteDir/''${file%.scm}.go" "$file"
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
+    "uuid generate"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/elb/guile-uuid";
+    description = "UUID generation and manipulation library for GNU Guile";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
