From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] console-braille: init at 1.12
Date: Sun, 04 Oct 2026 15:27:10 +0000
Message-ID: <570193.patch.5a162432fa00@nixpkgs.nixlore.dev>
In-Reply-To: <570193@nixpkgs.nixlore.dev>
References: <570193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570193/commits/5a162432fa000f03bc314c2e6718423e03d3e25a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/console-braille/package.nix | 58 +++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/co/console-braille/package.nix

diff --git a/pkgs/by-name/co/console-braille/package.nix b/pkgs/by-name/co/console-braille/package.nix
new file mode 100644
index 000000000000..02980645104b
--- /dev/null
+++ b/pkgs/by-name/co/console-braille/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  buildPackages,
+  installFonts,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "console-braille";
+  version = "1.12";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "a11y-team";
+    repo = "console-braille";
+    tag = "debian/${finalAttrs.version}";
+    hash = "sha256-TaPFEGdoY6yZICCENF1275q0CydVCR5b8JHY7vXjjFg=";
+  };
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+  nativeBuildInputs = [
+    installFonts
+    installShellFiles
+  ];
+
+  makeFlags = [
+    "BUILD_CC=$(CC_FOR_BUILD)"
+    "CC=${stdenv.cc.targetPrefix}cc"
+  ];
+
+  env.LC_ALL = "C.UTF-8";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin setbrlkeys gen-psf-block
+    for arch in keymaps/*; do
+      install -Dm644 -t $out/share/$arch/include $arch/include/*
+    done
+    installManPage setbrlkeys.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Braille fonts and keymaps for the Linux console";
+    homepage = "https://salsa.debian.org/a11y-team/console-braille";
+    changelog = "https://salsa.debian.org/a11y-team/console-braille/-/blob/${finalAttrs.src.tag}/debian/changelog";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ miniharinn ];
+  };
+})
