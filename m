From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mquickjs: init at 0-unstable-2026-11-09
Date: Thu, 25 Dec 2025 19:27:46 +0000
Message-ID: <474181.patch.1174e2a418da@nixpkgs.nixlore.dev>
In-Reply-To: <474181@nixpkgs.nixlore.dev>
References: <474181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474181/commits/1174e2a418daf887b759b9b71881d73693cf44f3
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mquickjs/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mq/mquickjs/package.nix

diff --git a/pkgs/by-name/mq/mquickjs/package.nix b/pkgs/by-name/mq/mquickjs/package.nix
new file mode 100644
index 000000000000..12433a1c30de
--- /dev/null
+++ b/pkgs/by-name/mq/mquickjs/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "mquickjs";
+  version = "0-unstable-2026-11-09";
+
+  src = fetchFromGitHub {
+    owner = "bellard";
+    repo = "mquickjs";
+    rev = "4119f6819ccb5bae2d21a18a106e89522d18ad45";
+    hash = "sha256-k4HTfzxSB5pcWOzJwyclo05ncP35lSKCWf6iN7sSeg4=";
+  };
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "HOST_CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ./mqjs -t $out/bin
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    PATH="$out/bin:$PATH"
+
+    # Programs exit with code 1 when testing help, so grep for a string
+    (mqjs --help 2>&1 || true) | grep --quiet "MicroQuickJS"
+
+    mqjs --eval "console.log('Output from eval');" | grep --quiet "Output from eval"
+
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    homepage = "https://github.com/bellard/mquickjs";
+    description = "Micro QuickJS, a JavaScript engine for microcontrollers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "mqjs";
+  };
+}
