From: "sweenu" <contact@sweenu.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] relay-server: init at 0.9.3
Date: Tue, 17 Feb 2026 05:39:03 +0000
Message-ID: <491293.patch.3bcf657bf165@nixpkgs.nixlore.dev>
In-Reply-To: <491293@nixpkgs.nixlore.dev>
References: <491293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491293/commits/3bcf657bf165db612b31d55482019b8a87188dc5
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/relay-server/package.nix | 43 ++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/re/relay-server/package.nix

diff --git a/pkgs/by-name/re/relay-server/package.nix b/pkgs/by-name/re/relay-server/package.nix
new file mode 100644
index 000000000000..068f76e7dbf9
--- /dev/null
+++ b/pkgs/by-name/re/relay-server/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "relay-server";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "No-Instructions";
+    repo = "relay-server";
+    rev = finalAttrs.version;
+    hash = "sha256-9UhyRJ10JthiZM1ipXNp5UrzXXmUwfMkEYE3ecddgM8=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/crates";
+
+  cargoHash = "sha256-r69vyDokrexfaZ655J6kTWJfZRl1BiV/1LmkzVgLirY=";
+
+  cargoBuildFlags = [
+    "--package"
+    "relay"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "relay"
+  ];
+
+  # Sets the value of the "relay-server-version" HTTP response header
+  env.GIT_VERSION = finalAttrs.version;
+
+  meta = {
+    description = "Self-hosted document collaboration server for Relay.md";
+    homepage = "https://github.com/No-Instructions/relay-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sweenu ];
+    mainProgram = "relay";
+    platforms = lib.platforms.linux;
+  };
+})
