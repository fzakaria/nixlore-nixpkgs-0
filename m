From: "Matt Michie" <mmichie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chevron: init at 0.5.1
Date: Tue, 19 May 2026 19:24:49 +0000
Message-ID: <522033.patch.bff67a6f16b1@nixpkgs.nixlore.dev>
In-Reply-To: <522033@nixpkgs.nixlore.dev>
References: <522033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522033/commits/bff67a6f16b1ba3ecb66ebf80f3e5853550e2fcb
X-GitHub-Login: mmichie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast, configurable powerline prompt segments and tmux window titles
for zsh, bash, and fish. Single-binary CLI rendering path, git status,
and tmux titles using libgit2.

Built with `buildNoDefaultFeatures = true` plus the `banner` and
`weather` features so the system libgit2 is linked instead of the
vendored copy that ships in chevron's default feature set.

Also adds mmichie to maintainers.

Assisted-by: Claude Code:claude-opus-4.7
---
 maintainers/maintainer-list.nix     |  5 +++
 pkgs/by-name/ch/chevron/package.nix | 65 +++++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ch/chevron/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3242041cde63..329ac84ca8f8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18349,6 +18349,11 @@
     githubId = 2597803;
     name = "Matthias Meschede";
   };
+  mmichie = {
+    github = "mmichie";
+    githubId = 12953;
+    name = "Matt Michie";
+  };
   mmilata = {
     email = "martin@martinmilata.cz";
     github = "mmilata";
diff --git a/pkgs/by-name/ch/chevron/package.nix b/pkgs/by-name/ch/chevron/package.nix
new file mode 100644
index 000000000000..7deabec83375
--- /dev/null
+++ b/pkgs/by-name/ch/chevron/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  stdenv,
+  apple-sdk_15,
+  libiconv,
+  nix-update-script,
+  testers,
+  chevron,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "chevron";
+  version = "0.5.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "shiprock";
+    repo = "chevron";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+2vf/OIAClDilqIkkTXcwmi8UDYIK+sMqC0ZHNOnlUA=";
+  };
+
+  cargoHash = "sha256-0MElTChJ3agjj97cJWwS87Zch5yhpItCOku/6g6PbUw=";
+
+  # Link the system libgit2 rather than the vendored copy chevron's
+  # default features pull in.
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "banner"
+    "weather"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
+    libiconv
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = chevron; };
+  };
+
+  meta = {
+    description = "Configurable powerline prompt segments and tmux window titles for zsh, bash, and fish";
+    homepage = "https://github.com/shiprock/chevron";
+    changelog = "https://github.com/shiprock/chevron/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mmichie ];
+    mainProgram = "chevron";
+  };
+})
