From: =?utf-8?q?=C3=81kos_Seres?= <seresakos2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/56] multica-cli: init at 0.2.21
Date: Fri, 01 May 2026 21:36:30 +0000
Message-ID: <515623.patch.408c815669b6@nixpkgs.nixlore.dev>
In-Reply-To: <515623@nixpkgs.nixlore.dev>
References: <515623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515623/commits/408c815669b60721663da5c6777855faf38848ab
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multica-cli/package.nix | 54 +++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/mu/multica-cli/package.nix

diff --git a/pkgs/by-name/mu/multica-cli/package.nix b/pkgs/by-name/mu/multica-cli/package.nix
new file mode 100644
index 000000000000..eefc862af298
--- /dev/null
+++ b/pkgs/by-name/mu/multica-cli/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  __structuredAttrs = true;
+
+  pname = "multica-cli";
+  version = "0.2.21";
+
+  src = fetchFromGitHub {
+    owner = "multica-ai";
+    repo = "multica";
+    rev = "v${version}";
+    hash = "sha256-13xhPBLV3aWf5ESn4L2rGXXFTrYVejF+HQnTCGlE1bg=";
+  };
+
+  sourceRoot = "${src.name}/server";
+
+  vendorHash = "sha256-1rifzInFK8od9XAYWEuHU16ni2+gaDhlDIHc7WeuLU4=";
+
+  subPackages = [ "cmd/multica" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=nixpkg"
+    "-X main.date=1970-01-01T00:00:00Z"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd multica \
+      --bash <($out/bin/multica completion bash) \
+      --zsh <($out/bin/multica completion zsh) \
+      --fish <($out/bin/multica completion fish)
+  '';
+
+  meta = {
+    description = "CLI for the Multica managed agents platform";
+    homepage = "https://github.com/multica-ai/multica";
+    changelog = "https://github.com/multica-ai/multica/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ akosseres ];
+    mainProgram = "multica";
+  };
+}
