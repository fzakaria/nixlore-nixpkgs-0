From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svg-term: init at 2.1.1
Date: Tue, 14 Oct 2025 21:54:15 +0000
Message-ID: <452079.patch.8e9939c0c779@nixpkgs.nixlore.dev>
In-Reply-To: <452079@nixpkgs.nixlore.dev>
References: <452079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452079/commits/8e9939c0c779d1900153761bddbc7945392fddce
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svg-term/package.nix | 54 ++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sv/svg-term/package.nix

diff --git a/pkgs/by-name/sv/svg-term/package.nix b/pkgs/by-name/sv/svg-term/package.nix
new file mode 100644
index 000000000000..403880384937
--- /dev/null
+++ b/pkgs/by-name/sv/svg-term/package.nix
@@ -0,0 +1,54 @@
+{
+  asciinema,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  lib,
+  makeWrapper,
+  nodejs,
+  stdenv,
+  versionCheckHook,
+  yarnBuildHook,
+  yarnConfigHook,
+  yarnInstallHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "svg-term";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "marionebl";
+    repo = "svg-term-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sB4/SM48UmqaYKj6kzfjzITroL0l/QL4Gg5GSrQ+pdk=";
+  };
+
+  yarnOfflineCache = fetchYarnDeps {
+    inherit (finalAttrs) src;
+    hash = "sha256-4Q1NP3VhnACcrZ1XUFPtgSlk1Eh8Kp02rOgijoRJFcI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    nodejs
+    yarnBuildHook
+    yarnConfigHook
+    yarnInstallHook
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  # Some things work without asciinema on the PATH, but --command does not.
+  postInstall = ''
+    wrapProgram $out/bin/svg-term --prefix PATH : ${lib.makeBinPath [ asciinema ]}
+  '';
+
+  meta = {
+    description = "Share terminal sessions as razor-sharp animated SVG everywhere";
+    homepage = "https://github.com/marionebl/svg-term-cli";
+    license = lib.licenses.mit;
+    mainProgram = "svg-term";
+    maintainers = with lib.maintainers; [ samestep ];
+  };
+})
