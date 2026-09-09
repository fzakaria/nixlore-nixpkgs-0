From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mithril: init at 0.1.3
Date: Wed, 09 Sep 2026 17:00:42 +0000
Message-ID: <561661.patch.cabe86116cca@nixpkgs.nixlore.dev>
In-Reply-To: <561661@nixpkgs.nixlore.dev>
References: <561661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561661/commits/cabe86116cca96d401d552f64ccc081c3a313478
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mithril/package.nix | 38 +++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/mi/mithril/package.nix

diff --git a/pkgs/by-name/mi/mithril/package.nix b/pkgs/by-name/mi/mithril/package.nix
new file mode 100644
index 000000000000..1e8e84afa88b
--- /dev/null
+++ b/pkgs/by-name/mi/mithril/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mithril";
+  version = "0.1.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nmatt0";
+    repo = "mithril";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GsJFTsW34e1W4b+zBmy9XfY2y/eGdsg0YANZAd733i4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IoT firmware identification and extraction";
+    homepage = "https://github.com/nmatt0/mithril";
+    changelog = "https://github.com/nmatt0/mithril/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "mithril";
+  };
+})
