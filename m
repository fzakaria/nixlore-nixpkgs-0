From: "lordgreg" <lordgreg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rodeo: init at 0.6.0
Date: Mon, 28 Sep 2026 17:07:20 +0000
Message-ID: <567946.patch.a1c08465e567@nixpkgs.nixlore.dev>
In-Reply-To: <567946@nixpkgs.nixlore.dev>
References: <567946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567946/commits/a1c08465e567f48ca61595d24a26f09cc0706cd3
X-GitHub-Login: lordgreg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dual-pane terminal file manager with Vim-style keybindings, written in
Rust. Packages the v0.6.0 GitHub release via fetchFromGitHub, built with
rustPlatform.buildRustPackage against the project's committed Cargo.lock.

Two tests are skipped in checkPhase, both sandbox artifacts rather than
real bugs:
- config::tests::a_start_directory_that_no_longer_exists_falls_back_to_home
  expects $HOME to exist; Nix's build sandbox deliberately sets it to a
  nonexistent /homeless-shelter path to catch impure builds.
- updater::tests::macos_new_version_available assumes a macOS update-check
  context this sandbox doesn't provide.

Both are covered by 'cargo test --locked --all' on a normal host in the
project's own CI.

Assisted-by: pi coding agent (Anthropic Claude Sonnet 5)
---
 maintainers/maintainer-list.nix   |  5 +++
 pkgs/by-name/ro/rodeo/package.nix | 52 +++++++++++++++++++++++++++++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ro/rodeo/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 356b6ef2a6c7..6d5c2f7d8f24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16881,6 +16881,11 @@
     github = "Lord-Valen";
     githubId = 46138807;
   };
+  lordgreg = {
+    name = "Gregor";
+    github = "lordgreg";
+    githubId = 480546;
+  };
   lordmzte = {
     name = "Moritz Thomae";
     email = "lord@mzte.de";
diff --git a/pkgs/by-name/ro/rodeo/package.nix b/pkgs/by-name/ro/rodeo/package.nix
new file mode 100644
index 000000000000..161573c8459b
--- /dev/null
+++ b/pkgs/by-name/ro/rodeo/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rodeo";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "lordgreg";
+    repo = "rodeo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+elJAVUt7baiFyDSEczE4NngTs8tv9VxU9QxX0PZvxM=";
+  };
+
+  cargoHash = "sha256-YnSlEn6CUQU/rGFeki7SEknFpw4pRDP1AU+wNn6ac24=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  # Same two sandbox-only failures skipped in flake.nix — see the comment
+  # there for why (Nix sets $HOME to a nonexistent path during checkPhase,
+  # and the macOS updater test assumes a context this sandbox doesn't have).
+  checkFlags = [
+    "--skip=config::tests::a_start_directory_that_no_longer_exists_falls_back_to_home"
+    "--skip=updater::tests::macos_new_version_available"
+  ];
+
+  postInstall = ''
+    installManPage docs/rodeo.1
+    install -d "$out/share/rodeo/themes"
+    install -m644 themes/*.toml "$out/share/rodeo/themes/"
+  '';
+
+  meta = {
+    description = "Dual-pane terminal file manager with Vim-style keybindings";
+    longDescription = ''
+      Rodeo is a terminal file manager inspired by Norton and Midnight
+      Commander. It pairs the classic dual-pane layout with Vim-style
+      keybindings, a rich preview (syntax highlighting, images, archive
+      listings, PDF text, hex dumps), and themes.
+    '';
+    homepage = "https://github.com/lordgreg/rodeo";
+    changelog = "https://github.com/lordgreg/rodeo/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    mainProgram = "rodeo";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ lordgreg ];
+  };
+})
