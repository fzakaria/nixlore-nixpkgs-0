From: "Laurent Le Houerou" <laurent@lehouerou.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waves: init at 0.1.41
Date: Wed, 11 Feb 2026 17:58:19 +0000
Message-ID: <489484.patch.43a71f8f3e97@nixpkgs.nixlore.dev>
In-Reply-To: <489484@nixpkgs.nixlore.dev>
References: <489484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489484/commits/43a71f8f3e979ec610450eaf70d3954e629aa8f3
X-GitHub-Login: llehouerou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waves/package.nix | 49 +++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/wa/waves/package.nix

diff --git a/pkgs/by-name/wa/waves/package.nix b/pkgs/by-name/wa/waves/package.nix
new file mode 100644
index 000000000000..1e68e1a5d34a
--- /dev/null
+++ b/pkgs/by-name/wa/waves/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  alsa-lib,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "waves";
+  version = "0.1.41";
+
+  src = fetchFromGitHub {
+    owner = "llehouerou";
+    repo = "waves";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-F3ZJSaL8e8TO2J0k3p33zrqMwurw6xIA+AuloNp3Zw0=";
+  };
+
+  vendorHash = "sha256-jUwA7KOHceuwSUMDzex8MHCBYvMPRkfkyk5THvXsF+M=";
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-driven terminal music player with Soulseek integration, Last.fm scrobbling, and radio mode";
+    homepage = "https://github.com/llehouerou/waves";
+    changelog = "https://github.com/llehouerou/waves/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ llehouerou ];
+    mainProgram = "waves";
+  };
+})
