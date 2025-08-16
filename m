From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sinkzone: init at 0.1.0
Date: Sat, 16 Aug 2025 06:42:41 +0000
Message-ID: <434155.patch.8b6789daae49@nixpkgs.nixlore.dev>
In-Reply-To: <434155@nixpkgs.nixlore.dev>
References: <434155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434155/commits/8b6789daae49b51018ec6ad8e878b769f9fec6ba
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sinkzone/package.nix | 65 ++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/si/sinkzone/package.nix

diff --git a/pkgs/by-name/si/sinkzone/package.nix b/pkgs/by-name/si/sinkzone/package.nix
new file mode 100644
index 000000000000..52d18984bd59
--- /dev/null
+++ b/pkgs/by-name/si/sinkzone/package.nix
@@ -0,0 +1,65 @@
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
+  pname = "sinkzone";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "berbyte";
+    repo = "sinkzone";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CYVaqtTvAGlN6o5gZxGgc+a25x5PlVmQEPYDBF9pehw=";
+  };
+
+  vendorHash = "sha256-JZwkL+EFCMP8m5wRVmARrAhfHy2/uAC74/f9PGYR4eg=";
+
+  # Read the installed man page instead of one relative to the working directory
+  postPatch = ''
+    substituteInPlace cmd/man.go \
+      --replace-fail '"docs/sinkzone.1"' \
+                     '"${placeholder "out"}/share/man/man1/sinkzone.1"'
+  '';
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" ];
+
+  postInstall = ''
+    installManPage docs/sinkzone.1
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd sinkzone \
+      --bash <($out/bin/sinkzone completion bash) \
+      --fish <($out/bin/sinkzone completion fish) \
+      --zsh <($out/bin/sinkzone completion zsh)
+  '';
+
+  # Keep the man page readable by the built-in fallback when man is missing
+  dontGzipMan = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "DNS-based productivity tool that blocks distractions and helps you stay focused";
+    longDescription = ''
+      Sinkzone is a local DNS resolver that enforces an allowlist during
+      focus sessions.  Every DNS request is blocked unless the domain is
+      explicitly allowed, which leaves no feeds, notifications or
+      unexpected connections while you work.
+    '';
+    homepage = "https://github.com/berbyte/sinkzone";
+    changelog = "https://github.com/berbyte/sinkzone/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "sinkzone";
+  };
+})
