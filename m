From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastermind: init at 1.0.0
Date: Wed, 11 Mar 2026 21:56:22 +0000
Message-ID: <499048.patch.7d17acd217cc@nixpkgs.nixlore.dev>
In-Reply-To: <499048@nixpkgs.nixlore.dev>
References: <499048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499048/commits/7d17acd217cc6574b2280bfe387551b13f452c2f
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mastermind/package.nix | 47 ++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ma/mastermind/package.nix

diff --git a/pkgs/by-name/ma/mastermind/package.nix b/pkgs/by-name/ma/mastermind/package.nix
new file mode 100644
index 000000000000..1604cbb64406
--- /dev/null
+++ b/pkgs/by-name/ma/mastermind/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  installShellFiles,
+  scdoc,
+
+  # nativeInstallCheckInputs
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mastermind";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "mahyarmirrashed";
+    repo = "mastermind";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WWM3OnPJm5BvD2l5KnKrlfKqvMcyrpStcji1joq28hg=";
+  };
+
+  cargoHash = "sha256-N6zjgcaJRwRdmvIXzwFeiW1YCpRV6P2P7uj7D2EK0IQ=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    scdoc
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  postInstall = ''
+    scdoc < doc/mastermind.6.scd > mastermind.6
+    installManPage mastermind.6
+  '';
+
+  meta = {
+    description = "A game of cunning and logic";
+    homepage = "https://github.com/mahyarmirrashed/mastermind";
+    license = lib.licenses.mit;
+    mainProgram = "mastermind";
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+  };
+})
