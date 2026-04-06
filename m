From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bin: init at 0.29.4
Date: Mon, 06 Apr 2026 00:19:49 +0000
Message-ID: <507119.patch.7f419d30e5ac@nixpkgs.nixlore.dev>
In-Reply-To: <507119@nixpkgs.nixlore.dev>
References: <507119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507119/commits/7f419d30e5ac0006f4c98a058b0be74c6185e74a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bin/package.nix | 64 +++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/bi/bin/package.nix

diff --git a/pkgs/by-name/bi/bin/package.nix b/pkgs/by-name/bi/bin/package.nix
new file mode 100644
index 000000000000..36e6d19755ce
--- /dev/null
+++ b/pkgs/by-name/bi/bin/package.nix
@@ -0,0 +1,64 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  nix-update-script,
+  stdenv,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "bin";
+  version = "0.29.4";
+
+  src = fetchFromGitHub {
+    owner = "marcosnils";
+    repo = "bin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NsP+b5d25E44L64VDulWjTkRvOJeE9qhiVtMSRyP+gU=";
+  };
+
+  vendorHash = "sha256-/i1bfoo+s7VN1LIubqByebzbS++9JMjdvqr/2eH+ugY=";
+
+  __structuredAttrs = true;
+
+  # Tests start local HTTP servers
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-s"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # Without a default path, loading the config prompts for a download directory
+    export BIN_CONFIG=$(mktemp)
+    echo '{"default_path": "/tmp", "bins": {}}' >"$BIN_CONFIG"
+
+    for shell in bash fish zsh; do
+      installShellCompletion --cmd bin \
+        --"$shell" <("$out"/bin/bin completion "$shell")
+    done
+
+    # installShellCompletion doesn't support PowerShell
+    mkdir -p "$out"/share/powershell
+    "$out"/bin/bin completion powershell >"$out"/share/powershell/bin.ps1
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Effortless binary manager";
+    homepage = "https://github.com/marcosnils/bin";
+    changelog = "https://github.com/marcosnils/bin/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "bin";
+  };
+})
