From: "Kevin Pita" <gitkevin@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bast: init at 0.6.6
Date: Fri, 31 Jul 2026 15:29:04 +0000
Message-ID: <547801.patch.9db3ab52d727@nixpkgs.nixlore.dev>
In-Reply-To: <547801@nixpkgs.nixlore.dev>
References: <547801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547801/commits/9db3ab52d727c4ac4291d947ace995baddded496
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Bast, a terminal SSH host picker, key manager, and CLI.

Assisted-by: Pi (OpenAI GPT-5.6-sol)
---
 pkgs/by-name/ba/bast/package.nix | 64 ++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/ba/bast/package.nix

diff --git a/pkgs/by-name/ba/bast/package.nix b/pkgs/by-name/ba/bast/package.nix
new file mode 100644
index 000000000000..3ec61ffb4837
--- /dev/null
+++ b/pkgs/by-name/ba/bast/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  openssh,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bast";
+  version = "0.6.6";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ellipse-software";
+    repo = "bast";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e5rXlHmSIDTH5sDJO+ivaPgreHobtbVYT2tY/N6Db7E=";
+  };
+
+  modRoot = "apps/bast";
+  vendorHash = "sha256-PZVzmdRrElupXiaPGJrTK2uILGEa05R6OjEwdNWXOLw=";
+
+  env.CGO_ENABLED = 0;
+
+  nativeBuildInputs = [ makeWrapper ];
+  nativeCheckInputs = [ openssh ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/bast" \
+      --prefix PATH : ${lib.makeBinPath [ openssh ]}
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/bast --version | grep -F "bast v${finalAttrs.version}"
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Fast terminal SSH host picker, key manager, and CLI";
+    homepage = "https://github.com/ellipse-software/bast";
+    changelog = "https://github.com/ellipse-software/bast/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kevinpita ];
+    mainProgram = "bast";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
+  };
+})
