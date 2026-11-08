From: "AIV" <aiv-tmc@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixport: init at 0.2.0
Date: Sun, 08 Nov 2026 12:15:44 +0000
Message-ID: <584924.patch.88380cb4a55e@nixpkgs.nixlore.dev>
In-Reply-To: <584924@nixpkgs.nixlore.dev>
References: <584924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584924/commits/88380cb4a55ea48831118960c38d9f5e3dc567b8
X-GitHub-Login: aiv-tmc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixport/package.nix | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixport/package.nix

diff --git a/pkgs/by-name/ni/nixport/package.nix b/pkgs/by-name/ni/nixport/package.nix
new file mode 100644
index 000000000000..985dbcdc8eaf
--- /dev/null
+++ b/pkgs/by-name/ni/nixport/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+  nix-update-script,
+  nix,
+  bubblewrap,
+  zstd,
+  gnutar,
+  util-linux,
+  coreutils,
+  glibc,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nixport";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "aiv-tmc";
+    repo = "nixport";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KO0JzbndfJB1hgbyBABkIMf1QU7Rrz82SrItFhd38MY=";
+  };
+
+  cargoHash = "sha256-RkfqkEzSfAryUPrkeKvuTUQFKMEXskb52yeMDv0zzq0=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/nixport \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nix
+          bubblewrap
+          zstd
+          gnutar
+          util-linux
+          coreutils
+          glibc.bin
+        ]
+      }
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Portable Nix applications in a single file";
+    homepage = "https://github.com/aiv-tmc/nixport";
+    changelog = "https://github.com/aiv-tmc/nixport/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aiv-tmc ];
+    mainProgram = "nixport";
+    platforms = lib.platforms.linux;
+  };
+})
