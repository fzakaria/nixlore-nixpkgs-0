From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] late-cli: init at 0.33.13
Date: Tue, 30 Jun 2026 13:50:49 +0000
Message-ID: <537068.patch.b36ff163aced@nixpkgs.nixlore.dev>
In-Reply-To: <537068@nixpkgs.nixlore.dev>
References: <537068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537068/commits/b36ff163aceddca7164fe43d81a8e9593438c0d6
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/late-cli/package.nix | 38 ++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/la/late-cli/package.nix

diff --git a/pkgs/by-name/la/late-cli/package.nix b/pkgs/by-name/la/late-cli/package.nix
new file mode 100644
index 000000000000..2fcc181e4fda
--- /dev/null
+++ b/pkgs/by-name/la/late-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "late-cli";
+  version = "0.33.13";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mpiorowski";
+    repo = "late-sh";
+    tag = "v${finalAttrs.version}-cli";
+    hash = "sha256-D09d4VTyb7qjW+8cQ9DUMdtp+OM47qOmyBmnFb3juHg=";
+  };
+
+  cargoHash = "sha256-JofFkvcd0SMED7RQxPYa8s4cEn55sUDD1vn+waQemm0=";
+
+  cargoBuildFlags = [
+    "--package=late-cli"
+    "--bin=late"
+  ];
+
+  meta = {
+    description = "Companion CLI for late.sh";
+    longDescription = ''
+      late-cli is a companion CLI for late.sh, a cozy terminal cloubhouse for developers.
+      It provides local audio playback, paired controls, and visualizer sync.
+    '';
+    homepage = "https://late.sh";
+    changelog = "https://github.com/mpiorowski/late-sh/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.fsl11Mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "late";
+  };
+})
