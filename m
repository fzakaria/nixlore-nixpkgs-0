From: "Ken Tobias" <634380+l1a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retch: init at 0.3.25
Date: Thu, 25 Jun 2026 16:02:28 +0000
Message-ID: <535318.patch.d6f4deab3003@nixpkgs.nixlore.dev>
In-Reply-To: <535318@nixpkgs.nixlore.dev>
References: <535318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535318/commits/d6f4deab3003dd1a2aa38a56d3e819ec68281820
X-GitHub-Login: l1a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-4-6)
---
 maintainers/maintainer-list.nix   |  6 ++++
 pkgs/by-name/re/retch/package.nix | 53 +++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/re/retch/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26d7e7fa77b5..9ddd56736d98 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15154,6 +15154,12 @@
     githubId = 27364685;
     name = "Lorenzo Pasqui";
   };
+  l1a = {
+    email = "kentobias@gmail.com";
+    github = "l1a";
+    githubId = 634380;
+    name = "Ken Tobias";
+  };
   l1n = {
     github = "l1n";
     githubId = 1367322;
diff --git a/pkgs/by-name/re/retch/package.nix b/pkgs/by-name/re/retch/package.nix
new file mode 100644
index 000000000000..14339e754216
--- /dev/null
+++ b/pkgs/by-name/re/retch/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  installShellFiles,
+  mandown,
+}:
+
+rustPlatform.buildRustPackage rec {
+  __structuredAttrs = true;
+
+  pname = "retch";
+  version = "0.3.25";
+
+  src = fetchFromGitHub {
+    owner = "l1a";
+    repo = "retch";
+    rev = "v${version}";
+    hash = "sha256-wUVqqPQEqLcZMerG8H1baczYF9kMb3SctRtWGJeAgUQ=";
+  };
+
+  cargoHash = "sha256-zF2PodKPYjKrhvNZUAxnkA0LlZQiAhEqralSPtTFJ0U=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+    mandown
+  ];
+
+  postBuild = ''
+    DATE="June 2026"
+    mandown docs/retch.1.md RETCH 1 | sed -e 's/\\fB\\fB/\\fB/g' -e 's/\\fP\\fP/\\fP/g' -e "s/\\.TH \"RETCH\" 1/\\.TH \"RETCH\" \"1\" \"$DATE\" \"retch ${version}\" \"System Information Fetcher\"/" > docs/retch.1
+  '';
+
+  postInstall = ''
+    installManPage docs/retch.1
+
+    installShellCompletion --cmd retch \
+      --bash <($out/bin/retch --completions bash) \
+      --zsh <($out/bin/retch --completions zsh) \
+      --fish <($out/bin/retch --completions fish)
+  '';
+
+  meta = {
+    description = "A fast, feature-rich system information fetcher written in Rust";
+    homepage = "https://github.com/l1a/retch";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.l1a ];
+    mainProgram = "retch";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+}
