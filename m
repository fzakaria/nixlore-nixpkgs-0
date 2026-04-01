From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-gonest: init at 0-unstable-2025-12-17
Date: Wed, 01 Apr 2026 20:07:46 +0000
Message-ID: <505796.patch.eeea15fbf324@nixpkgs.nixlore.dev>
In-Reply-To: <505796@nixpkgs.nixlore.dev>
References: <505796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505796/commits/eeea15fbf3240231925c9568a972599962662c80
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: jack rosenberg <56937175+jackrosenberg@users.noreply.github.com>
---
 pkgs/by-name/gh/gh-gonest/package.nix | 71 +++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-gonest/package.nix

diff --git a/pkgs/by-name/gh/gh-gonest/package.nix b/pkgs/by-name/gh/gh-gonest/package.nix
new file mode 100644
index 000000000000..c83f616f7ccc
--- /dev/null
+++ b/pkgs/by-name/gh/gh-gonest/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  makeWrapper,
+  bashInteractive,
+  gh,
+  jq,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gh-gonest";
+  version = "0-unstable-2025-12-17";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "emmanuel-ferdman";
+    repo = "gh-gonest";
+    rev = "4be041b29e6e102b04b00f98619c818780060a60";
+    hash = "sha256-NTqq7y/6Gw1CXgmEpj7an2bT7d5ZFjjlV4zyBthC5yw=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ bashInteractive ];
+
+  # runtimeInputs is not used by mkDerivation directly, but defining it means
+  # the packages on the path at runtime can be more easily inspected and
+  # overridden.
+  runtimeInputs = [
+    gh
+    jq
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m755 gh-gonest "$out"/bin/gh-gonest
+
+    runHook postInstall
+  '';
+
+  # Use --suffix to ensure that, if the user has a `gh` executable (e.g.
+  # because they've set `programs.gh.package` in Home Manager), then that gets
+  # picked up first.
+  postFixup = ''
+    wrapProgram "$out"/bin/gh-gonest \
+      --suffix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version"
+      "branch"
+    ];
+  };
+
+  meta = {
+    homepage = "https://github.com/emmanuel-ferdman/gh-gonest";
+    description = "GitHub CLI extension for cleaning up ghost notifications";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.me-and ];
+    mainProgram = "gh-gonest";
+  };
+})
