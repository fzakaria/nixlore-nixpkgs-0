From: "DerGrumpf" <phil.keier@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pumpkin: init at 0.1.0-unstable-2026-07-25
Date: Fri, 24 Jul 2026 09:59:39 +0000
Message-ID: <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
In-Reply-To: <545183@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183/commits/d7674e2817bfe405c8a939e39be443117568f9a5
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pumpkin/package.nix | 49 +++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pu/pumpkin/package.nix

diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
new file mode 100644
index 000000000000..ce0c0fae11a8
--- /dev/null
+++ b/pkgs/by-name/pu/pumpkin/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "pumpkin";
+  version = "0.1.0-unstable-2026-07-25";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Pumpkin-MC";
+    repo = "Pumpkin";
+    rev = "0dfaf5d213e9bc281defa8315945160eddbc7f47";
+    hash = "sha256-b2Ws2zUPouJWFDEeqr3zJ+l0G4BQNg+pYo21LBQDSzk=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-xLFfb6ufSw6M6GIMcfvGfVYwN8kccK4+ufwHjdrLJxI=";
+
+  cargoBuildFlags = [
+    "--package"
+    "pumpkin"
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+    tests = {
+      nixos = nixosTests.pumpkin;
+    };
+  };
+
+  meta = {
+    description = "Minecraft server built entirely in Rust, focused on performance, compatibility and configurability";
+    homepage = "https://pumpkinmc.org/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      DerGrumpf
+      jk
+    ];
+    mainProgram = "pumpkin";
+    platforms = lib.platforms.unix;
+  };
+})
