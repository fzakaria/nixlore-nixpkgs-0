From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] moria: init at 0.1.0
Date: Wed, 09 Sep 2026 17:00:41 +0000
Message-ID: <561661.patch.52707f8fa0e4@nixpkgs.nixlore.dev>
In-Reply-To: <561661@nixpkgs.nixlore.dev>
References: <561661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561661/commits/52707f8fa0e4b4f3d00c740e5e88713da9db23b9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moria/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/mo/moria/package.nix

diff --git a/pkgs/by-name/mo/moria/package.nix b/pkgs/by-name/mo/moria/package.nix
new file mode 100644
index 000000000000..3affbca79d9b
--- /dev/null
+++ b/pkgs/by-name/mo/moria/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  xz,
+  lz4,
+  zstd,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "moria";
+  version = "0.1.0";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "nmatt0";
+    repo = "moria";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tzBJEUl2AbzZh4exjlhw7yv4JsgTj80DYngoRofJjgY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    zlib
+    xz
+    lz4
+    zstd
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "IoT firmware identification and extraction";
+    homepage = "https://github.com/nmatt0/moria";
+    changelog = "https://github.com/nmatt0/moria/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felbinger ];
+    mainProgram = "moria";
+  };
+})
