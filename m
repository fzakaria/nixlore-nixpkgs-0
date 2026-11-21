From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-musubi: init at 0.47.1
Date: Sat, 21 Nov 2026 18:56:43 +0000
Message-ID: <591418.patch.69d06452ff35@nixpkgs.nixlore.dev>
In-Reply-To: <591418@nixpkgs.nixlore.dev>
References: <591418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591418/commits/69d06452ff35b771a7a9ba9e6eca4f70731f2021
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-musubi/package.nix | 73 +++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-musubi/package.nix

diff --git a/pkgs/by-name/jj/jj-musubi/package.nix b/pkgs/by-name/jj/jj-musubi/package.nix
new file mode 100644
index 000000000000..7fd0b2b7962a
--- /dev/null
+++ b/pkgs/by-name/jj/jj-musubi/package.nix
@@ -0,0 +1,73 @@
+{
+  fetchFromGitHub,
+  git,
+  jujutsu,
+  lean4,
+  lib,
+  nix-update-script,
+  openssh,
+  pkg-config,
+  rustPlatform,
+  zstd,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jj-musubi";
+  version = "0.47.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bos";
+    repo = "jj-musubi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hiQDJf6/08SDCNxs+vN7zC/EF+te/vf2Swi0HP7mfaY=";
+  };
+
+  cargoHash = "sha256-gliTi21j3XqIMc7udbnMnU1JNu7SU9DsepeePG3jBXI=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    zstd
+  ];
+
+  nativeCheckInputs = [
+    git
+    jujutsu
+    lean4
+    openssh
+  ];
+
+  checkFlags = [
+    # The fake sudo script uses /bin/rm and other FHS paths unavailable in the sandbox,
+    # so cleanup fails and leaves the installation marker behind.
+    "--skip=login::process_tests::service_installation_tracks_success_and_keeps_services_separate"
+  ];
+
+  env = {
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  postPatch = ''
+    patchShebangs contrib/upgrade-from-source
+  '';
+
+  doCheck = false;
+  preCheck = ''
+    cd formal
+    lake build oracle
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keep jj repos in sync across your machines, live";
+    homepage = "https://github.com/bos/jj-musubi";
+    changelog = "https://github.com/bos/jj-musubi/blob/v${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bbigras ];
+    mainProgram = "jj-musubi";
+  };
+})
