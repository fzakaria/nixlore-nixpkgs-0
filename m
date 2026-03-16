From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workmux: init at 0.1.138
Date: Mon, 16 Mar 2026 20:41:43 +0000
Message-ID: <500510.patch.5d6b03392b79@nixpkgs.nixlore.dev>
In-Reply-To: <500510@nixpkgs.nixlore.dev>
References: <500510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500510/commits/5d6b03392b79b279f32204a475367284d792af46
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/wo/workmux/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/wo/workmux/package.nix

diff --git a/pkgs/by-name/wo/workmux/package.nix b/pkgs/by-name/wo/workmux/package.nix
new file mode 100644
index 000000000000..456395d535d3
--- /dev/null
+++ b/pkgs/by-name/wo/workmux/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  git,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "workmux";
+  version = "0.1.138";
+
+  src = fetchFromGitHub {
+    owner = "raine";
+    repo = "workmux";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FOKbfRmFTvK2exQfy+5DHHdlCwtsZuueZrcPNvHSncI=";
+  };
+
+  cargoHash = "sha256-Mil5l/VZLTQmhDGEXCTFNH1L4mGjt1wOLV11h2mn8pY=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    git
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export HOME=$TMPDIR
+    installShellCompletion --cmd workmux \
+      --bash <($out/bin/workmux completions bash) \
+      --fish <($out/bin/workmux completions fish) \
+      --zsh <($out/bin/workmux completions zsh)
+  '';
+
+  meta = {
+    description = "Orchestrate git worktrees and terminal multiplexer windows as isolated development environments";
+    homepage = "https://github.com/raine/workmux";
+    changelog = "https://github.com/raine/workmux/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cpcloud ];
+    mainProgram = "workmux";
+  };
+})
