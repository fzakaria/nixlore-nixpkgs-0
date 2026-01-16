From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-workon: init at 0-unstable-2025-02-14
Date: Fri, 16 Jan 2026 22:51:46 +0000
Message-ID: <480837.patch.84ea2717acf4@nixpkgs.nixlore.dev>
In-Reply-To: <480837@nixpkgs.nixlore.dev>
References: <480837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480837/commits/84ea2717acf4a38ddec11eafdb4a8221ad75fc59
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
---
 pkgs/by-name/gh/gh-workon/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-workon/package.nix

diff --git a/pkgs/by-name/gh/gh-workon/package.nix b/pkgs/by-name/gh/gh-workon/package.nix
new file mode 100644
index 000000000000..f00b33212a3a
--- /dev/null
+++ b/pkgs/by-name/gh/gh-workon/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+
+  bash,
+  gh,
+  git,
+  fzf,
+  gnused,
+  gawk,
+
+  makeWrapper,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gh-workon";
+  version = "0-unstable-2025-02-14";
+
+  src = fetchFromGitHub {
+    owner = "chmouel";
+    repo = "gh-workon";
+    rev = "5018894c7a0c9b433db16cd69ad9a46cf46ba80e";
+    hash = "sha256-rFfyR44IgL1DerFbzVPSHk1fltDbln2Fh2QQTTashac=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [ bash ];
+
+  strictDeps = true;
+
+  runtimeDeps = [
+    gh
+    git
+    fzf
+    gnused
+    gawk
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D -m755 "gh-workon" "$out/bin/gh-workon"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/gh-workon" \
+      --prefix PATH : "${lib.makeBinPath finalAttrs.runtimeDeps}"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GitHub CLI extension to create git branches and worktrees from GitHub issues";
+    homepage = "https://github.com/chmouel/gh-workon";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      vdemeester
+      chmouel
+    ];
+    mainProgram = "gh-workon";
+    inherit (gh.meta) platforms;
+  };
+})
