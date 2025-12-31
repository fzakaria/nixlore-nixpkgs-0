From: "udontur" <h@hadrian.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] instagram-cli: init at 1.4.0
Date: Wed, 31 Dec 2025 08:26:32 +0000
Message-ID: <475508.patch.ff418b8d3ae5@nixpkgs.nixlore.dev>
In-Reply-To: <475508@nixpkgs.nixlore.dev>
References: <475508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475508/commits/ff418b8d3ae5c9a33130ef44fa1f0d8fd43b742e
X-GitHub-Login: hhei48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/instagram-cli/package.nix | 50 +++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/in/instagram-cli/package.nix

diff --git a/pkgs/by-name/in/instagram-cli/package.nix b/pkgs/by-name/in/instagram-cli/package.nix
new file mode 100644
index 000000000000..4ac4e984746e
--- /dev/null
+++ b/pkgs/by-name/in/instagram-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  nodejs_24,
+  buildNpmPackage,
+}:
+let
+  nixVersion = "1.4.0";
+  ghHash = "sha256-fX4B6osknyyr0a3IadCIdQPR/iL4vbe8iUC/cOtrCVs=";
+  npmHash = "sha256-62jtyccDlvqp6OZP0DcmuPBv82xZms1u/m2SEedcHEg=";
+in
+buildNpmPackage {
+  pname = "instagram-cli";
+  version = nixVersion;
+
+  src = fetchFromGitHub {
+    owner = "supreme-gg-gg";
+    repo = "instagram-cli";
+    tag = "ts-v${nixVersion}";
+    hash = ghHash;
+  };
+
+  npmDepsHash = npmHash;
+
+  nativeBuildInputs = [
+    nodejs_24
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    cp -a "./dist/." "$out/bin"
+    cp -a "./node_modules" "$out"
+
+    makeWrapper "${nodejs_24}/bin/node" "$out/bin/instagram-cli" \
+      --add-flags "$out/bin/cli.js"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    mainProgram = "instagram-cli";
+    description = "Unofficial CLI and terminal client for Instagram";
+    homepage = "https://github.com/supreme-gg-gg/instagram-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ udontur ];
+    platforms = lib.platforms.all;
+  };
+}
