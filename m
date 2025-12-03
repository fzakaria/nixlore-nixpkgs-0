From: "LuckShiba" <luckshiba@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] dgop: init at 0.1.11
Date: Wed, 03 Dec 2025 08:59:40 +0000
Message-ID: <467407.patch.1b2e065a3bc8@nixpkgs.nixlore.dev>
In-Reply-To: <467407@nixpkgs.nixlore.dev>
References: <467407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467407/commits/1b2e065a3bc842be723fc9a1f9b414b60b5d4792
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dg/dgop/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/dg/dgop/package.nix

diff --git a/pkgs/by-name/dg/dgop/package.nix b/pkgs/by-name/dg/dgop/package.nix
new file mode 100644
index 000000000000..cb04ca653be3
--- /dev/null
+++ b/pkgs/by-name/dg/dgop/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "dgop";
+  version = "0.1.11";
+
+  src = fetchFromGitHub {
+    owner = "AvengeMedia";
+    repo = "dgop";
+    tag = "v${version}";
+    hash = "sha256-QhzRn7pYN35IFpKjjxJAj3GPJECuC+VLhoGem3ezycc=";
+  };
+
+  vendorHash = "sha256-kO8b/eV5Vm/Fwzyzb0p8N9SkNlhkJLmEiPYmR2m5+po=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv $out/bin/{cli,dgop}
+
+    installShellCompletion --cmd dgop \
+      --bash <($out/bin/dgop completion bash) \
+      --fish <($out/bin/dgop completion fish) \
+      --zsh <($out/bin/dgop completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "API & CLI for System & Process Monitoring";
+    homepage = "https://github.com/AvengeMedia/dgop";
+    changelog = "https://github.com/AvengeMedia/dgop/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ luckshiba ];
+    mainProgram = "dgop";
+    platforms = lib.platforms.unix;
+  };
+}
