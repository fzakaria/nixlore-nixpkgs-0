From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifycli: init at 2.1.0
Date: Tue, 02 Dec 2025 15:32:40 +0000
Message-ID: <467169.patch.1c5d27d3aeb2@nixpkgs.nixlore.dev>
In-Reply-To: <467169@nixpkgs.nixlore.dev>
References: <467169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467169/commits/1c5d27d3aeb2dcde4eb72af6d42a0b545a3c71b4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/doronbehar/spotifycli
---
 pkgs/by-name/sp/spotifycli/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotifycli/package.nix

diff --git a/pkgs/by-name/sp/spotifycli/package.nix b/pkgs/by-name/sp/spotifycli/package.nix
new file mode 100644
index 000000000000..afdcb100d5dc
--- /dev/null
+++ b/pkgs/by-name/sp/spotifycli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "spotifycli";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "doronbehar";
+    repo = "spotifycli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AJysKgk58R0LwcXO0UzpgYmflJlAIqvaiyMRP8R9xGE=";
+  };
+
+  vendorHash = "sha256-MJtOJ4ZYSspumvPnK0ANL1wvWng9Na4+IlmBCoA80Hw=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd spotifycli \
+      --bash <($out/bin/spotifycli completion bash) \
+      --zsh  <($out/bin/spotifycli completion zsh ) \
+      --fish <($out/bin/spotifycli completion fish)
+  '';
+
+  meta = {
+    description = "CLI to manage Spotify playlists";
+    homepage = "https://github.com/doronbehar/spotifycli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    mainProgram = "spotifycli";
+  };
+})
