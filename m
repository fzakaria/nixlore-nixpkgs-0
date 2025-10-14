From: "adam" <me@adamperkowski.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nvrs: init at 0.1.9
Date: Tue, 14 Oct 2025 22:10:08 +0000
Message-ID: <452082.patch.61b868358e01@nixpkgs.nixlore.dev>
In-Reply-To: <452082@nixpkgs.nixlore.dev>
References: <452082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452082/commits/61b868358e019ae436a1b1c8e6fc4cee2a3aee1d
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: azey <me@azey.net>
Signed-off-by: adam <me@adamperkowski.dev>
---
 pkgs/by-name/nv/nvrs/package.nix | 56 ++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/nv/nvrs/package.nix

diff --git a/pkgs/by-name/nv/nvrs/package.nix b/pkgs/by-name/nv/nvrs/package.nix
new file mode 100644
index 000000000000..e0509633fe8c
--- /dev/null
+++ b/pkgs/by-name/nv/nvrs/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  nix-update-script,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nvrs";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "adamperkowski";
+    repo = "nvrs";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6ATkebFYuOOvhzSO+gClPbtaz9/Zph4m8/cqkufRYFw=";
+  };
+
+  cargoHash = "sha256-h3egaj4RQImxIf0MB8ZM9V92Xlml5BK++s7RJQwAk+E=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  buildFeatures = [ "cli" ];
+  cargoBuildFlags = [
+    "--bin"
+    "nvrs"
+  ];
+
+  # Skip tests that rely on network access.
+  # We're also not running cli tokio tests because they don't implement skipping functionality.
+  cargoTestFlags = [
+    "--lib"
+    "--"
+    "--skip=api::aur::request_test"
+    "--skip=api::crates_io::request_test"
+    "--skip=api::gitea::request_test"
+    "--skip=api::github::request_test"
+    "--skip=api::gitlab::request_test"
+    "--skip=api::regex::request_test"
+  ];
+
+  passthru.update-script = nix-update-script { };
+
+  meta = {
+    description = "Fast new version checker for software releases";
+    homepage = "https://nvrs.adamperkowski.dev";
+    changelog = "https://github.com/adamperkowski/nvrs/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ adamperkowski ];
+    mainProgram = "nvrs";
+    platforms = lib.platforms.linux;
+  };
+})
