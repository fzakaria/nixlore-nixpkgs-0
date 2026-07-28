From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uu-shadow: init at 0.6.0
Date: Tue, 28 Jul 2026 11:29:01 +0000
Message-ID: <546635.patch.1050d458fe13@nixpkgs.nixlore.dev>
In-Reply-To: <546635@nixpkgs.nixlore.dev>
References: <546635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546635/commits/1050d458fe1395326ad556b3c3e23d41a23b9955
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uu-shadow/package.nix | 37 +++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/uu/uu-shadow/package.nix

diff --git a/pkgs/by-name/uu/uu-shadow/package.nix b/pkgs/by-name/uu/uu-shadow/package.nix
new file mode 100644
index 000000000000..fc533c15f947
--- /dev/null
+++ b/pkgs/by-name/uu/uu-shadow/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  libxcrypt,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "uu-shadow";
+  version = "0.6.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "uutils";
+    repo = "shadow";
+    tag = finalAttrs.version;
+    hash = "sha256-yvLvm4vBnbHgBHSy/mX0YMCt+5u33mCbSJ9EtYMLIcU=";
+  };
+
+  cargoHash = "sha256-mnNpLf27Vqhjb8/oebjRRpcy2BJvMWPC3mcbjXJlMRA=";
+
+  buildInputs = [ libxcrypt ];
+
+  cargoBuildFlags = [ "--workspace" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Memory-safe Rust reimplementation of Linux shadow-utils";
+    homepage = "https://github.com/uutils/shadow";
+    license = lib.licenses.mit;
+    mainProgram = "shadow-rs";
+    maintainers = with lib.maintainers; [ kyehn ];
+    platforms = lib.platforms.linux;
+  };
+})
