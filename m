From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lasuite-calendars-frontend: init at unstable-2026-04-20
Date: Wed, 06 May 2026 11:14:11 +0000
Message-ID: <517277.patch.3103bed7970a@nixpkgs.nixlore.dev>
In-Reply-To: <517277@nixpkgs.nixlore.dev>
References: <517277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517277/commits/3103bed7970a303e7bfea4d587f5b2e9cf39ba06
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lasuite-calendars-frontend/package.nix | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-calendars-frontend/package.nix

diff --git a/pkgs/by-name/la/lasuite-calendars-frontend/package.nix b/pkgs/by-name/la/lasuite-calendars-frontend/package.nix
new file mode 100644
index 000000000000..ed07226d1cde
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-calendars-frontend/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  npmHooks,
+  fetchNpmDeps,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lasuite-calendars";
+  version = "unstable-2026-04-20";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "suitenumerique";
+    repo = "calendars";
+    rev = "f70d7164f827bbb050b8b810eac055b9e538645a";
+    hash = "sha256-fY6OGFq91FzVp2W4iiE1QLgguusBJExNpRGorUsSLLc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/frontend";
+
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
+    npmHooks.npmBuildHook
+  ];
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) version src sourceRoot;
+    hash = "sha256-r1NsETPteYcY0xG0Yo6zOcq3q0yMxXTZl0iNaYpq8Gg=";
+  };
+
+  npmBuildScript = "build";
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r apps/calendars/out/ $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "A modern, open-source calendar application for managing events and schedules";
+    homepage = "https://github.com/suitenumerique/calendars";
+    changelog = "https://github.com/suitenumerique/calendars/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      soyouzpanda
+    ];
+    platforms = lib.platforms.all;
+  };
+})
