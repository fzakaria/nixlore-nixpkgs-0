From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] some-sass-language-server: init at 2.3.8
Date: Tue, 02 Jun 2026 15:32:34 +0000
Message-ID: <527185.patch.56b5334d7743@nixpkgs.nixlore.dev>
In-Reply-To: <527185@nixpkgs.nixlore.dev>
References: <527185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527185/commits/56b5334d7743757d852534db9dfef47b8f380e3b
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../so/some-sass-language-server/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/so/some-sass-language-server/package.nix

diff --git a/pkgs/by-name/so/some-sass-language-server/package.nix b/pkgs/by-name/so/some-sass-language-server/package.nix
new file mode 100644
index 000000000000..4a9064632aa6
--- /dev/null
+++ b/pkgs/by-name/so/some-sass-language-server/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  pkg-config,
+  libsecret,
+  nix-update-script,
+}:
+buildNpmPackage (finalAttrs: {
+  pname = "some-sass-language-server";
+  version = "2.3.8";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wkillerud";
+    repo = "some-sass";
+    rev = "some-sass-language-server@${finalAttrs.version}";
+    hash = "sha256-jmpkZReeVuf10juWMy7QO/q1Sm7kye3NTpMCeB8kG48=";
+  };
+
+  strictDeps = true;
+
+  npmDepsHash = "sha256-sSumbDqiztUuTs+amYv83I6odbrIOOawXeJxdF2xkA4=";
+  npmBuildScript = "build:production";
+  npmRebuildFlags = [ "--ignore-scripts" ];
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libsecret ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{libexec,bin}
+    cp -r packages/language-server $out/libexec/some-sass-language-server
+    ln -s $out/libexec/some-sass-language-server/bin/some-sass-language-server $out/bin
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "some-sass-language-server@(.*)"
+    ];
+  };
+
+  meta = {
+    description = "Language server with improved support for SCSS, Sass indented and SassDoc";
+    homepage = "https://wkillerud.github.io/some-sass";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    mainProgram = "some-sass-language-server";
+    maintainers = [ lib.maintainers.bandithedoge ];
+  };
+})
