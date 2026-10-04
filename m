From: "Abdurrahman Hussain" <2321000+abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ziggity: init at 0.62.0
Date: Sun, 04 Oct 2026 21:17:51 +0000
Message-ID: <570288.patch.9a90fa72a298@nixpkgs.nixlore.dev>
In-Reply-To: <570288@nixpkgs.nixlore.dev>
References: <570288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570288/commits/9a90fa72a29840fcb34403e60ccdd673887ef091
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/ziggity/package.nix | 90 +++++++++++++++++++++++++++++
 1 file changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziggity/package.nix

diff --git a/pkgs/by-name/zi/ziggity/package.nix b/pkgs/by-name/zi/ziggity/package.nix
new file mode 100644
index 000000000000..986ceec5b875
--- /dev/null
+++ b/pkgs/by-name/zi/ziggity/package.nix
@@ -0,0 +1,90 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zig_0_17,
+  gitMinimal,
+  bash,
+  coreutils,
+  gnugrep,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+let
+  zig = zig_0_17;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ziggity";
+  version = "0.62.0";
+
+  src = fetchFromGitHub {
+    owner = "simoarpe";
+    repo = "ziggity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-QnG99z3v9Eba3XAfH0+SSsDpp0D2UyQyIGDl00yW5wg=";
+  };
+
+  zigDeps = zig.fetchDeps {
+    inherit (finalAttrs) src pname version;
+    fetchAll = true;
+    hash = "sha256-OjvuVDDu5l6pxx0Yew0TxqZQ6OsnPeU7x3ZMfnvhdLU=";
+  };
+
+  # Tests run git with a hardcoded macOS-style PATH
+  postPatch = ''
+    substituteInPlace src/app.zig src/git.zig \
+      --replace-fail "/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin" \
+        "${
+          lib.makeBinPath [
+            gitMinimal
+            bash
+            coreutils
+            gnugrep
+          ]
+        }"
+  '';
+
+  postConfigure = ''
+    ln -s ${finalAttrs.zigDeps} "$ZIG_GLOBAL_CACHE_DIR/p"
+  '';
+
+  nativeBuildInputs = [
+    zig.hook
+    makeBinaryWrapper
+  ];
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  doCheck = true;
+  nativeCheckInputs = [ gitMinimal ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+    git config --global user.name nixbld
+    git config --global user.email nixbld@localhost
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/ziggity \
+      --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast, keyboard-driven terminal UI for Git";
+    homepage = "https://ziggity.dev";
+    changelog = "https://github.com/simoarpe/ziggity/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ abuibrahim ];
+    mainProgram = "ziggity";
+    inherit (zig.meta) platforms;
+  };
+})
