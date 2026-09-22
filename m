From: "cakeforcat" <julia@cakeforcat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plenty: init at 0.1.0
Date: Tue, 22 Sep 2026 21:38:23 +0000
Message-ID: <566012.patch.8d81db3df4c9@nixpkgs.nixlore.dev>
In-Reply-To: <566012@nixpkgs.nixlore.dev>
References: <566012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566012/commits/8d81db3df4c992b950c0715bb109a5d4ac829913
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plenty/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/pl/plenty/package.nix

diff --git a/pkgs/by-name/pl/plenty/package.nix b/pkgs/by-name/pl/plenty/package.nix
new file mode 100644
index 000000000000..79ae977d2956
--- /dev/null
+++ b/pkgs/by-name/pl/plenty/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "plenty";
+  version = "0.1.0-unstable-2025-10-30";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "pcarrier";
+    repo = "plenty";
+    rev = "d4d5eda28578d1c8e01bfef60235ed435989bd99";
+    hash = "sha256-tyGJS0M+6zuAGrtgJ6vgbAxkzcAI7yOEcoobpxb0K5M=";
+  };
+
+  cargoHash = "sha256-2QmmF6KWyvZw3oRv8sJhb4HYfEQyPFnLBixKTQyUYJo=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "fish shells unified history";
+    homepage = "https://github.com/pcarrier/plenty";
+    license = lib.licenses.mit;
+    mainProgram = "plenty";
+    maintainers = with lib.maintainers; [ cakeforcat ];
+    platforms = lib.platforms.linux;
+  };
+})
