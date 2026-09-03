From: "mihakrumpestar" <70652456+mihakrumpestar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] panix: init at 0.9.2
Date: Thu, 03 Sep 2026 18:01:36 +0000
Message-ID: <559611.patch.4376b7bd4944@nixpkgs.nixlore.dev>
In-Reply-To: <559611@nixpkgs.nixlore.dev>
References: <559611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559611/commits/4376b7bd494486afce69bfe090a5bbec0e6c4764
X-GitHub-Login: mihakrumpestar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Panix, a Universal Nix Deployment Orchestrator.

https://github.com/mihakrumpestar/panix
---
 pkgs/by-name/pa/panix/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pa/panix/package.nix

diff --git a/pkgs/by-name/pa/panix/package.nix b/pkgs/by-name/pa/panix/package.nix
new file mode 100644
index 000000000000..a1662e9643de
--- /dev/null
+++ b/pkgs/by-name/pa/panix/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "panix";
+  version = "0.9.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mihakrumpestar";
+    repo = "panix";
+    rev = "v${version}";
+    hash = "sha256-1dHxDPJ76LGxqm8/5qoC8d63J6faPvj//FiUlj8jisg=";
+  };
+
+  subPackages = [ "cmd/panix" ];
+
+  ldflags = [ "-s" ];
+
+  env.CGO_ENABLED = 0;
+
+  doCheck = false;
+
+  vendorHash = "sha256-c+Qjn/RTZdSOFeqCaANBLaJl3zFeJYe7lIAve35rDkQ=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd panix \
+      --bash <($out/bin/panix completion -c bash) \
+      --fish <($out/bin/panix completion -c fish) \
+      --zsh <($out/bin/panix completion -c zsh)
+  '';
+
+  meta = with lib; {
+    description = "Universal Nix Deployment Orchestrator";
+    homepage = "https://github.com/mihakrumpestar/panix";
+    changelog = "https://github.com/mihakrumpestar/panix/releases/tag/v${version}";
+    license = licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ mihakrumpestar ];
+    platforms = platforms.all;
+    mainProgram = "panix";
+  };
+}
