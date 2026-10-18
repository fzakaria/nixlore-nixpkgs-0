From: "Kacper Uminski" <kacper@lysator.liu.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-awk: init at 0-unstable-2026-10-17
Date: Sun, 18 Oct 2026 23:08:47 +0000
Message-ID: <575781.patch.52b85f99f5e7@nixpkgs.nixlore.dev>
In-Reply-To: <575781@nixpkgs.nixlore.dev>
References: <575781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575781/commits/52b85f99f5e77bba39c219449640cddc396da8f2
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-awk/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/uu/uutils-awk/package.nix

diff --git a/pkgs/by-name/uu/uutils-awk/package.nix b/pkgs/by-name/uu/uutils-awk/package.nix
new file mode 100644
index 000000000000..3789ee651345
--- /dev/null
+++ b/pkgs/by-name/uu/uutils-awk/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  libclang,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uutils-awk";
+  version = "0-unstable-2026-11-07";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "awk";
+    rev = "39dd36a073d79847a94f53f63e1193709ec5d43e";
+    hash = "sha256-aJ+mFTA+UAUOglTFSEECYExiHmZ056DSgivMXkp0AyU=";
+  };
+
+  cargoHash = "sha256-sSvn5BDDtgnhvIdnQXDBP7YdxqzAWqsTaslrVa7MZ4w=";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex=^(?!latest-commit.*)(.*)$"
+    ];
+  };
+
+  env.LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  buildInputs = [
+    libclang.lib
+  ];
+
+  # Checks fail to compile in release mode. :(
+  checkType = "debug";
+
+  meta = {
+    description = "Rust implementation of awk";
+    homepage = "https://github.com/uutils/awk";
+    license = lib.licenses.mit;
+    mainProgram = "awk";
+    maintainers = with lib.maintainers; [ kacper-uminski ];
+  };
+})
