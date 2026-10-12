From: "joaofelipegalvao" <176946005+joaofelipegalvao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tensaku: init at 0.29.0
Date: Mon, 12 Oct 2026 13:40:41 +0000
Message-ID: <573201.patch.c07a0db6e803@nixpkgs.nixlore.dev>
In-Reply-To: <573201@nixpkgs.nixlore.dev>
References: <573201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573201/commits/c07a0db6e8035052ac6c7acb5f4efa8d6d3b76da
X-GitHub-Login: joaofelipegalvao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Screenshot annotation tool for Wayland, a fork of satty that keeps
annotations movable and editable after they are drawn, and adds scroll
capture, a layer panel and image pasting.

Built from source rather than the upstream release tarball. Notes on the
non-obvious parts:

- rust-toolchain.toml pins a channel for upstream CI. There is no rustup to
  honour it here, so it is removed rather than left as a pin nothing reads.
- The ci-release feature is what makes build.rs write the generated shell
  completions and man page into completions/ and man/ in the build tree.
  Without it they go to $OUT_DIR only, where they cannot be installed from.
  Upstream's own PKGBUILD and flatpak manifest install from those paths.
- wrapGAppsHook4 is load-bearing beyond schema and icon wrapping: relm4-icons
  only resolves its resources after gtk::init() when the binary is wrapped.
- libxkbcommon is required since the scroll-capture chord recorder landed;
  without it the link fails with "cannot find -lxkbcommon".
- assets/tensaku-edit adapts the "editor <path>" convention other tools
  expect, since tensaku takes its input as a flag. It shells out to wl-copy,
  which cannot come from the caller's PATH.
- The test suite wants a Wayland display and a writable HOME, so checks are
  disabled.

Built and checked on x86_64-linux only: nixpkgs-review rev HEAD, the binary
reporting its version, and the installed man page rendering.

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/te/tensaku/package.nix | 96 +++++++++++++++++++++++++++++
 1 file changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/te/tensaku/package.nix

diff --git a/pkgs/by-name/te/tensaku/package.nix b/pkgs/by-name/te/tensaku/package.nix
new file mode 100644
index 000000000000..cb79f5db9d5d
--- /dev/null
+++ b/pkgs/by-name/te/tensaku/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  pkg-config,
+  wrapGAppsHook4,
+  gtk4,
+  gtk4-layer-shell,
+  libadwaita,
+  libepoxy,
+  fontconfig,
+  glib,
+  libGL,
+  libxkbcommon,
+  wl-clipboard,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tensaku";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "jondkinney";
+    repo = "tensaku";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IAjvMaN0R+dPtdOR26uLYRT+yjpIz/ZA3V4pKa6nue4=";
+  };
+
+  cargoHash = "sha256-q+jS+NX/AKWwaidEQrJMF2hMW+UCb1XJ9zA9Tc5iH5A=";
+
+  __structuredAttrs = true;
+
+  # rust-toolchain.toml pins a channel for upstream's CI. There is no rustup
+  # to honour it here, so remove it rather than leave a pin nothing reads.
+  postPatch = ''
+    rm -f rust-toolchain.toml
+  '';
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    fontconfig
+    glib
+    gtk4
+    gtk4-layer-shell
+    libadwaita
+    libepoxy
+    libGL
+    libxkbcommon
+  ];
+
+  # Without this feature build.rs writes the generated completions and man page
+  # into $OUT_DIR only, where they cannot be installed from. With it they land
+  # in completions/ and man/ in the build tree, which is what upstream's own
+  # PKGBUILD and flatpak manifest install from.
+  buildFeatures = [ "ci-release" ];
+
+  # tensaku takes its input path as a flag, so upstream ships assets/tensaku-edit
+  # to adapt the "editor <path>" convention other tools expect. It shells out to
+  # wl-copy, which cannot come from the caller's PATH.
+  postInstall = ''
+    substituteInPlace assets/tensaku-edit \
+      --replace-fail 'exec tensaku \' 'exec '"$out"'/bin/tensaku \' \
+      --replace-fail '--copy-command wl-copy' '--copy-command ${lib.getExe' wl-clipboard "wl-copy"}'
+    install -Dm755 assets/tensaku-edit $out/bin/tensaku-edit
+
+    install -Dm644 dev.tensaku.Tensaku.desktop \
+      $out/share/applications/dev.tensaku.Tensaku.desktop
+    install -Dm644 assets/tensaku.svg \
+      $out/share/icons/hicolor/scalable/apps/dev.tensaku.Tensaku.svg
+
+    installManPage man/tensaku.1
+    installShellCompletion --cmd tensaku \
+      --bash completions/tensaku.bash \
+      --fish completions/tensaku.fish \
+      --zsh completions/_tensaku
+  '';
+
+  # The test suite wants a Wayland display and a writable HOME.
+  doCheck = false;
+
+  meta = {
+    description = "Screenshot annotation tool for Wayland with movable annotations";
+    homepage = "https://tensaku.dev";
+    changelog = "https://github.com/jondkinney/tensaku/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mpl20;
+    mainProgram = "tensaku";
+    maintainers = with lib.maintainers; [ joaofelipegalvao ];
+    platforms = lib.platforms.linux;
+  };
+})
