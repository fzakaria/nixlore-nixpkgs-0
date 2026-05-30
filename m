From: "Steve Morin" <steve.morin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] togl: init at 0.5.0
Date: Sat, 30 May 2026 22:18:32 +0000
Message-ID: <526149.patch.4c974e875df8@nixpkgs.nixlore.dev>
In-Reply-To: <526149@nixpkgs.nixlore.dev>
References: <526149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526149/commits/4c974e875df827672101ad8c879ca77fd5d693e4
X-GitHub-Login: smorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/togl/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/to/togl/package.nix

diff --git a/pkgs/by-name/to/togl/package.nix b/pkgs/by-name/to/togl/package.nix
new file mode 100644
index 000000000000..10c1a9d5528a
--- /dev/null
+++ b/pkgs/by-name/to/togl/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "togl";
+  version = "0.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "smorin";
+    repo = "toggle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JUs98p2FDWG4/0mh8LnX0UhPOKIuaBFBixqdnhjxGyM=";
+  };
+
+  cargoHash = "sha256-LO8dAvm9OegESxobknPBF5FrSCcQ29qNymPATWJ14z4=";
+
+  # Virtual workspace: build and test only the CLI crate (binaries `toggle`, `togl`).
+  cargoBuildFlags = [
+    "-p"
+    "togl-cli"
+  ];
+  cargoTestFlags = [
+    "-p"
+    "togl-cli"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for toggling code comments across multiple languages";
+    homepage = "https://github.com/smorin/toggle";
+    changelog = "https://github.com/smorin/toggle/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ smorin ];
+    mainProgram = "togl";
+  };
+})
