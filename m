From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gocron: init at 0.9.14
Date: Mon, 11 May 2026 22:33:55 +0000
Message-ID: <519182.patch.9d38d3367ad7@nixpkgs.nixlore.dev>
In-Reply-To: <519182@nixpkgs.nixlore.dev>
References: <519182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519182/commits/9d38d3367ad7596b16f585794aca34e54dd837e3
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocron/package.nix | 107 +++++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/go/gocron/package.nix

diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
new file mode 100644
index 000000000000..e93a8745a476
--- /dev/null
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  fetchFromGitHub,
+  nodejs,
+  fetchYarnDeps,
+  yarnConfigHook,
+  yarnBuildHook,
+  yarnInstallHook,
+  stdenv,
+  buildGoModule,
+  makeWrapper,
+  bash,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+
+  pname = "gocron";
+  version = "0.9.14";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "flohoss";
+    repo = "gocron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LKjK5V+WrzTJlWPytafy8Ypva41RW4/12aSGaJj572I=";
+  };
+
+  gocron-web = stdenv.mkDerivation (finalAttrsWebassets: {
+    pname = "${finalAttrs.pname}-web";
+    src = "${finalAttrs.src}/web";
+    inherit (finalAttrs) version;
+
+    yarnOfflineCache = fetchYarnDeps {
+      yarnLock = finalAttrsWebassets.src + "/yarn.lock";
+      hash = "sha256-f0xnF9gd3c0KPrORPVkApyWPy+DazyzHeQu32wWybiw=";
+    };
+
+    nativeBuildInputs = [
+      yarnConfigHook
+      yarnBuildHook
+      yarnInstallHook
+      nodejs
+    ];
+
+    preBuild = ''
+      yarn types
+    '';
+
+    postBuild = ''
+      mv dist/ $out
+    '';
+
+  });
+
+  vendorHash = "sha256-VbmS9Fh0pr/dUB+pZBqKbi4bu6Do/3TRr9uI3TmGsOM=";
+
+  postPatch = ''
+    substituteInPlace handlers/web.go \
+      --replace-fail "web/assets" "${finalAttrs.gocron-web}/assets" \
+      --replace-fail "web/static" "${finalAttrs.gocron-web}/static" \
+      --replace-fail "web/index.html" "${finalAttrs.gocron-web}/index.html"
+    substituteInPlace main.go \
+      --replace-fail '"github.com/flohoss/gocron/internal/software"' "" \
+      --replace-fail "software.Install()" ""
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/flohoss/gocron/internal/buildinfo.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gocron --prefix PATH : ${
+      lib.makeBinPath [
+        bash
+      ]
+    }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "gocron-web"
+    ];
+  };
+
+  meta = {
+    description = "Task scheduler built with Go and Vue.js.";
+    homepage = "https://github.com/flohoss/gocron";
+    license = lib.licenses.mit;
+    mainProgram = "gocron";
+    maintainers = with lib.maintainers; [
+      juliusfreudenberger
+    ];
+  };
+
+})
