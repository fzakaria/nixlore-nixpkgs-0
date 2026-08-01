From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshp: init at 1.1.4
Date: Sat, 01 Aug 2026 03:04:36 +0000
Message-ID: <547955.patch.d908df461173@nixpkgs.nixlore.dev>
In-Reply-To: <547955@nixpkgs.nixlore.dev>
References: <547955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547955/commits/d908df4611735721147ff2d785ba93cc53b67b9b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
Co-authored-by: h7x4 <h7x4@nani.wtf>
(cherry picked from commit 5e51996eaa2f8264c89f908a0d219ad11de3838d)
---
 pkgs/by-name/ss/sshp/package.nix | 52 ++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshp/package.nix

diff --git a/pkgs/by-name/ss/sshp/package.nix b/pkgs/by-name/ss/sshp/package.nix
new file mode 100644
index 000000000000..d0e0fea6110b
--- /dev/null
+++ b/pkgs/by-name/ss/sshp/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sshp";
+  version = "1.1.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bahamas10";
+    repo = "sshp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4DrNGQQ1ETKuLiB3N+3KnRxx4BEhrCOgskpowbF/KWc=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D sshp "$out/bin/sshp"
+    installManPage man/sshp.1
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Parallel SSH Executor";
+    mainProgram = "sshp";
+    longDescription = ''
+      sshp manages multiple ssh processes and handles coalescing the output to the terminal.
+      By default, sshp will read a file of newline-separated hostnames or IPs and fork ssh
+      subprocesses for them, redirecting the stdout and stderr streams of the child
+      line-by-line to stdout of sshp itself.
+    '';
+    homepage = "https://github.com/bahamas10/sshp";
+    license = lib.licenses.mit;
+    platforms = with lib.platforms; linux ++ darwin ++ freebsd;
+    maintainers = with lib.maintainers; [ theCapypara ];
+  };
+})
