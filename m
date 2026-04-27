From: "Franta Bartik" <fb@franta.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] talos-pilot: init at 0.1.9
Date: Mon, 27 Apr 2026 15:53:32 +0000
Message-ID: <514082.patch.decd7e0ff493@nixpkgs.nixlore.dev>
In-Reply-To: <514082@nixpkgs.nixlore.dev>
References: <514082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514082/commits/decd7e0ff493ae9d87765fdb16e20a4ed145caf4
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talos-pilot/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ta/talos-pilot/package.nix

diff --git a/pkgs/by-name/ta/talos-pilot/package.nix b/pkgs/by-name/ta/talos-pilot/package.nix
new file mode 100644
index 000000000000..3103674cfde0
--- /dev/null
+++ b/pkgs/by-name/ta/talos-pilot/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  protobuf,
+  nix-update-script,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "talos-pilot";
+  version = "0.1.9";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Handfish";
+    repo = "talos-pilot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OZF74efMWQkZgSbOnzyygzt4pRADY1liWVpvnzWns8Y=";
+  };
+
+  cargoHash = "sha256-loCYAgZhNtYs8aBbOJMLkS9i0XglOn6BrodLQROPMPQ=";
+
+  nativeBuildInputs = [
+    protobuf
+  ];
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    description = "Talos TUI for real-time node monitoring, log streaming, etcd health, and diagnostics";
+    homepage = "https://github.com/Handfish/talos-pilot";
+    changelog = "https://github.com/Handfish/talos-pilot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ frantathefranta ];
+    mainProgram = "talos-pilot";
+  };
+})
