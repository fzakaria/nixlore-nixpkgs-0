From: "Luuk Machielse" <luuk.machielse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bob-nvim: init at 4.1.6
Date: Thu, 11 Dec 2025 11:46:58 +0000
Message-ID: <469880.patch.24392eba9897@nixpkgs.nixlore.dev>
In-Reply-To: <469880@nixpkgs.nixlore.dev>
References: <469880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469880/commits/24392eba989755333b155c1e013f2746ddb846e0
X-GitHub-Login: kaasboteram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bob-nvim/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bo/bob-nvim/package.nix

diff --git a/pkgs/by-name/bo/bob-nvim/package.nix b/pkgs/by-name/bo/bob-nvim/package.nix
new file mode 100644
index 000000000000..7550587e0e2c
--- /dev/null
+++ b/pkgs/by-name/bo/bob-nvim/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "bob";
+  version = "4.1.6";
+
+  src = fetchFromGitHub {
+    owner = "MordechaiHadad";
+    repo = "bob";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XI/oNGKLXQ/fpB6MojhTsEgmmPH1pHECD5oZgc1r4rQ=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  cargoHash = "sha256-YSZcYTGnMnN/srh8Z15toq+GIyRKfFd+pGkFQl5gCuo=";
+
+  doCheck = false;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd bob \
+      --bash <($out/bin/bob complete bash) \
+      --fish <($out/bin/bob complete fish) \
+      --zsh <($out/bin/bob complete zsh) \
+      --nushell <($out/bin/bob complete nushell)
+  '';
+
+  meta = {
+    description = "Version manager for neovim";
+    homepage = "https://github.com/MordechaiHadad/bob";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaasboteram ];
+    mainProgram = "bob";
+  };
+})
