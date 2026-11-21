From: =?utf-8?q?Moritz_B=C3=B6hme?= <git-207b3e3a@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mender-cli: init at 2.0.0
Date: Sat, 21 Nov 2026 11:44:11 +0000
Message-ID: <591250.patch.cbda964aa2d1@nixpkgs.nixlore.dev>
In-Reply-To: <591250@nixpkgs.nixlore.dev>
References: <591250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591250/commits/cbda964aa2d1378d88c0d834e93b05dbb51ce9b3
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mender-cli/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/me/mender-cli/package.nix

diff --git a/pkgs/by-name/me/mender-cli/package.nix b/pkgs/by-name/me/mender-cli/package.nix
new file mode 100644
index 000000000000..096377ab0ffa
--- /dev/null
+++ b/pkgs/by-name/me/mender-cli/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+  stdenv,
+  installShellFiles,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mender-cli";
+  version = "2.0.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mendersoftware";
+    repo = "mender-cli";
+    tag = finalAttrs.version;
+    hash = "sha256-jFWC1g/ebgMIqgBFgotBDwPcGNmAK3VsvfjiuRCN1ws=";
+  };
+
+  vendorHash = "sha256-vlcq9HGezJsorwsaVwvIKxi1pSoo4wTPmc6qCCVDdfI=";
+
+  ldflags = [ "-s" ];
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+  buildInputs = [ openssl ];
+
+  passthru.updateScript = nix-update-script { };
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh powershell; do
+      installShellCompletion --cmd mender-cli --"$shell" <("$out/bin/mender-cli" completion "$shell")
+    done
+  '';
+
+  meta = {
+    description = "A general-purpose CLI for the Mender backend";
+    homepage = "https://github.com/mendersoftware/mender-cli";
+    changelog = "https://github.com/mendersoftware/mender-cli/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ MoritzBoehme ];
+    mainProgram = "mender-cli";
+  };
+})
