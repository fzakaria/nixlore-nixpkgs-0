From: "Esteve Fernandez" <esteve@apache.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pitchfork: init at 2.23.0
Date: Wed, 12 Aug 2026 15:44:26 +0000
Message-ID: <551924.patch.2fa7b1004e84@nixpkgs.nixlore.dev>
In-Reply-To: <551924@nixpkgs.nixlore.dev>
References: <551924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551924/commits/2fa7b1004e848b3a2cd41509cd9884fb256733bd
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 94 +++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/pi/pitchfork/package.nix

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
new file mode 100644
index 000000000000..f5bb6aa350c0
--- /dev/null
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+  rustPlatform,
+  stdenv,
+  ...
+}:
+
+let
+  pnpm = pnpm_10;
+in
+rustPlatform.buildRustPackage (
+  finalAttrs:
+  let
+    webui = stdenv.mkDerivation {
+      pname = "${finalAttrs.pname}-webui";
+      inherit (finalAttrs) version src;
+
+      sourceRoot = "${finalAttrs.src.name}/ui";
+      pnpmDeps = finalAttrs.pnpmDeps;
+
+      nativeBuildInputs = [
+        nodejs
+        pnpm
+        pnpmConfigHook
+      ];
+
+      buildPhase = ''
+        runHook preBuild
+
+        pnpm build
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p $out
+        cp -r dist/. $out/
+
+        runHook postInstall
+      '';
+    };
+  in
+  {
+    pname = "pitchfork";
+    version = "2.23.0";
+
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "jdx";
+      repo = "pitchfork";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-P3N4YquQPJ+xr/M6foK9r2EDKjOsslRVMU3aIsJr04U=";
+    };
+
+    cargoHash = "sha256-jNf0dTsZgS8CWBrGu+o1d11Nil9OgsLykxNkGxTd9aY=";
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit (finalAttrs) pname src version;
+      hash = finalAttrs.cargoHash;
+    };
+
+    pnpmDeps = fetchPnpmDeps {
+      inherit (finalAttrs) pname version src;
+      inherit pnpm;
+      sourceRoot = "${finalAttrs.src.name}/ui";
+      fetcherVersion = 3;
+      hash = "sha256-zh0JlHe6NDpsuDKsGq5Eto8Rx7gGLc7ayxV/NIhm4EQ=";
+    };
+
+    preBuild = ''
+      mkdir -p ui/dist
+      cp -r ${webui}/. ui/dist/
+    '';
+
+    doCheck = false;
+
+    meta = {
+      homepage = "https://pitchfork.jdx.dev";
+      description = "Daemons with DX";
+      changelog = "https://github.com/jdx/pitchfork/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+      license = lib.licenses.mit;
+      mainProgram = "pitchfork";
+      maintainers = with lib.maintainers; [ esteve ];
+    };
+  }
+)
