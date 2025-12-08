From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ygege: init at 0.7.1
Date: Mon, 08 Dec 2025 14:40:35 +0000
Message-ID: <469008.patch.5c7e0290af85@nixpkgs.nixlore.dev>
In-Reply-To: <469008@nixpkgs.nixlore.dev>
References: <469008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469008/commits/5c7e0290af85bd6326a5d6b0a1e3fc5b7cc7446c
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yg/ygege/package.nix | 42 +++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/yg/ygege/package.nix

diff --git a/pkgs/by-name/yg/ygege/package.nix b/pkgs/by-name/yg/ygege/package.nix
new file mode 100644
index 000000000000..605888abd967
--- /dev/null
+++ b/pkgs/by-name/yg/ygege/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  git,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ygege";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "UwUDev";
+    repo = "ygege";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-09pQOCACcwCW2UZY5SJJ9SnVTkUd4eU32ug0/Wov658=";
+  };
+
+  cargoHash = "sha256-vigCAb2hsMnjuZNKh8PHQ4VaLI6F3lQeJm/+esQZ6oc=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    git
+    rustPlatform.bindgenHook
+  ];
+
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "High-performance indexer for YGG Torrent";
+    homepage = "https://github.com/UwUDev/ygege";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nyanloutre ];
+    mainProgram = "ygege";
+  };
+})
