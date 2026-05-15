From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oniri: init
Date: Fri, 15 May 2026 13:56:53 +0000
Message-ID: <520461.patch.355c11b8ae45@nixpkgs.nixlore.dev>
In-Reply-To: <520461@nixpkgs.nixlore.dev>
References: <520461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520461/commits/355c11b8ae45fed0a588184478923dc8f3777df5
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oniri/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/on/oniri/package.nix

diff --git a/pkgs/by-name/on/oniri/package.nix b/pkgs/by-name/on/oniri/package.nix
new file mode 100644
index 000000000000..2881ff26bc04
--- /dev/null
+++ b/pkgs/by-name/on/oniri/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  ...
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "oniri";
+  version = "1.2.1";
+  rev = "v${finalAttrs.version}";
+  __structuredAttrs = true;
+  srcHash = "sha256-ficdMooufOXx2mUOGzn1R9YoxvySs4Tz9s0DMZ5crUM=";
+  cargoHash = "sha256-dYtRl4YX2zVaNcwpiwEjfVJcU4NGHvXkqsl+TqgMLP8=";
+
+  src = fetchFromGitHub {
+    owner = "Antiz96";
+    repo = finalAttrs.pname;
+    hash = finalAttrs.srcHash;
+    inherit (finalAttrs) rev;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  meta = {
+    description = "A tool that automatically maximizes the only window of a niri workspace";
+    homepage = "https://github.com/Antiz96/oniri";
+    license = lib.licenses.gpl3;
+    mainProgram = "oniri";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      zaphyra
+    ];
+  };
+})
