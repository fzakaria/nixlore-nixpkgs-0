From: "sshine" <simon@simonshine.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hcloud-upload-image: init at 1.3.0
Date: Thu, 22 Jan 2026 15:33:34 +0000
Message-ID: <482716.patch.db7973845541@nixpkgs.nixlore.dev>
In-Reply-To: <482716@nixpkgs.nixlore.dev>
References: <482716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482716/commits/db79738455412dc2c92e330adaf8ffbe4a46a2bc
X-GitHub-Login: sshine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hc/hcloud-upload-image/package.nix        | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/hc/hcloud-upload-image/package.nix

diff --git a/pkgs/by-name/hc/hcloud-upload-image/package.nix b/pkgs/by-name/hc/hcloud-upload-image/package.nix
new file mode 100644
index 000000000000..e38f5648bbb2
--- /dev/null
+++ b/pkgs/by-name/hc/hcloud-upload-image/package.nix
@@ -0,0 +1,51 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
+
+buildGoModule rec {
+  pname = "hcloud-upload-image";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "apricote";
+    repo = "hcloud-upload-image";
+    tag = "v${version}";
+    hash = "sha256-1u9tpzciYjB/EgBI81pg9w0kez7hHZON7+AHvfKW7k0=";
+  };
+
+  vendorHash = "sha256-IdOAUBPg0CEuHd2rdc7jOlw0XtnAhr3PVPJbnFs2+x4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      $out/bin/hcloud-upload-image completion $shell > hcloud.$shell
+      installShellCompletion hcloud.$shell
+    done
+  '';
+
+  env.GOWORK = "off";
+
+  meta = {
+    changelog = "https://github.com/apricote/hcloud-upload-image/releases/tag/v${version}";
+    description = "Quickly upload any raw disk images into your Hetzner Cloud projects";
+    mainProgram = "hcloud-upload-image";
+    homepage = "https://github.com/apricote/hcloud-upload-image";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      sshine
+    ];
+  };
+}
