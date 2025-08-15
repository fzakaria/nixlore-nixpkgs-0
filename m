From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] togo: init at 1.1.0
Date: Fri, 15 Aug 2025 06:43:26 +0000
Message-ID: <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
In-Reply-To: <433911@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911/commits/94824f6c52f35f0a2af054187e3794757c975e73
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/togo/package.nix | 48 ++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/to/togo/package.nix

diff --git a/pkgs/by-name/to/togo/package.nix b/pkgs/by-name/to/togo/package.nix
new file mode 100644
index 000000000000..00a51442b2e8
--- /dev/null
+++ b/pkgs/by-name/to/togo/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "togo";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "prime-run";
+    repo = "togo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7dlari3pjk/DXVwsdeHNbkulo6MlraRlFTMw5xHxxJk=";
+  };
+
+  vendorHash = "sha256-WXQXJrpsFDtJ081cSUOu2pAS2S+bT+3fS4Cyb9qFfCk=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd togo --$shell <($out/bin/togo completion $shell)
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fast and simple CLI/TUI task and todo manager";
+    longDescription = ''
+      togo is a command line task/todo management utility designed to
+      be simple, fast, and easy to use.
+    '';
+    homepage = "https://github.com/prime-run/togo";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "togo";
+  };
+})
