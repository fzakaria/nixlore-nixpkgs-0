From: "terrorbyte" <terrorbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foks-server: init at 0.1.5
Date: Fri, 18 Jul 2025 16:13:38 +0000
Message-ID: <426432.patch.4dc5df464b87@nixpkgs.nixlore.dev>
In-Reply-To: <426432@nixpkgs.nixlore.dev>
References: <426432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426432/commits/4dc5df464b87e8a8520df38303317661f95a6c54
X-GitHub-Login: terrorbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foks-server/package.nix | 107 ++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/fo/foks-server/package.nix

diff --git a/pkgs/by-name/fo/foks-server/package.nix b/pkgs/by-name/fo/foks-server/package.nix
new file mode 100644
index 000000000000..153b6289ec9c
--- /dev/null
+++ b/pkgs/by-name/fo/foks-server/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  buildNpmPackage,
+  pcsclite,
+  pkg-config,
+  nix-update-script,
+  stdenv,
+  tailwindcss_4,
+  templ,
+  uglify-js,
+  versionCheckHook,
+}:
+
+let
+  src = fetchFromGitHub {
+    owner = "foks-proj";
+    repo = "go-foks";
+    tag = "v${version}";
+    hash = "sha256-/+Z/afzj5y4CVU3qRymSIUzCabT2jAEBlKKoYgKlPRE=";
+  };
+  version = "0.1.5";
+  templFoks = templ.overrideAttrs (old: {
+    pname = "templ-foks";
+    version = "0.3.833";
+    src = old.src.override {
+      hash = "sha256-4K1MpsM3OuamXRYOllDsxxgpMRseFGviC4RJzNA7Cu8=";
+    };
+    vendorHash = "sha256-OPADot7Lkn9IBjFCfbrqs3es3F6QnWNjSOHxONjG4MM=";
+  });
+  foksNodeModules = buildNpmPackage {
+    pname = "foks-node-modules";
+    inherit version src;
+    npmDepsHash = "sha256-mASu3taprCYP+muRh4b+qUTce7YTdISf/QnmSvUy6Mo=";
+    dontNpmBuild = true;
+    sourceRoot = "${src.name}/server/web/frontend";
+    installPhase = ''
+      mkdir -p $out
+      cp -r node_modules $out/node_modules
+    '';
+  };
+in
+buildGoModule (finalAttrs: {
+  pname = "foks-server";
+  inherit version src;
+
+  vendorHash = "sha256-nTHsYMQjVaQM+g2MM++/BDVYfzIM4CaMM6eK5GQE6Cc=";
+
+  postPatch =
+    # Generate templates
+    ''
+      pushd ./server/web/templates
+      ${templFoks}/bin/templ generate
+      popd
+    ''
+    # Generate tailwind
+    + ''
+      pushd ./server/web/frontend
+      mkdir -p ../static/css
+      ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.min.css --minify
+      ${lib.getExe tailwindcss_4} -i ./css/input.css -o ../static/css/style.css
+      ${lib.getExe uglify-js} -c < ../static/js/foks.js > ../static/js/foks.min.js
+      popd
+    ''
+    # Copy htmx dependency from node modules
+    + ''
+      pushd ./server/web/static
+      mkdir -p ./js
+      cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.js ./js/htmx.js
+      cp ${foksNodeModules}/node_modules/htmx.org/dist/htmx.min.js ./js/htmx.min.js
+      popd
+    '';
+  subPackages = [
+    "server/foks-server"
+    "server/foks-tool"
+  ];
+  excludedPackages = [ "client" ];
+
+  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux) [ pcsclite ];
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  ldflags = [
+    "-X main.LinkerVersion=v${finalAttrs.version}"
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Federated key management and distribution system";
+    homepage = "https://foks.pub";
+    downloadPage = "https://github.com/foks-proj/go-foks";
+    changelog = "https://github.com/foks-proj/go-foks/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ poptart ];
+    mainProgram = "foks-server";
+  };
+})
