From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jj-spr: init at 0-unstable-2026-07-28
Date: Sun, 01 Mar 2026 04:11:07 +0000
Message-ID: <495420.patch.dc3071cf6b09@nixpkgs.nixlore.dev>
In-Reply-To: <495420@nixpkgs.nixlore.dev>
References: <495420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495420/commits/dc3071cf6b0948619732fca6bce8cdc8453166ca
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-spr/package.nix | 75 ++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/jj/jj-spr/package.nix

diff --git a/pkgs/by-name/jj/jj-spr/package.nix b/pkgs/by-name/jj/jj-spr/package.nix
new file mode 100644
index 000000000000..85af3620f5cf
--- /dev/null
+++ b/pkgs/by-name/jj/jj-spr/package.nix
@@ -0,0 +1,75 @@
+{
+  fetchFromGitHub,
+  git,
+  jujutsu,
+  lib,
+  libgit2,
+  makeBinaryWrapper,
+  nix-update-script,
+  pkg-config,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jj-spr";
+  version = "0-unstable-2026-07-28";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jennings";
+    repo = "jj-spr";
+    rev = "998ee83de8d7dee301a0109cc3feed421c86cae0";
+    hash = "sha256-djt781zEGhvhsI9CnFxCkopICFHg/hLpo2RK2HO0mfY=";
+  };
+
+  cargoHash = "sha256-4fRM2fMlEFM9d/W4QyBrBebtsQpPuq4hELKQBU74FLE=";
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    zlib
+  ];
+
+  env.LIBGIT2_NO_VENDOR = 1;
+
+  nativeCheckInputs = [
+    git
+    jujutsu
+    writableTmpDirAsHomeHook
+  ];
+
+  # Fall back to the packaged jj and git only when the user has none on PATH
+  postInstall = ''
+    wrapProgram $out/bin/jj-spr \
+      --suffix PATH : ${
+        lib.makeBinPath [
+          git
+          jujutsu
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Power tool for Jujutsu + GitHub workflows";
+    longDescription = ''
+      Super Pull Requests (SPR) is the power tool for Jujutsu + GitHub
+      workflows.  It enables amend-friendly single PRs and effortless
+      stacked PRs, bridging the gap between Jujutsu’s change-based
+      workflow and GitHub’s pull request model.
+    '';
+    homepage = "https://jennings.io/jj-spr/";
+    changelog = "https://github.com/jennings/jj-spr/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "jj-spr";
+  };
+})
