From: "Joshua Morris" <7028289+joshua-morris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] googler: init at 4.3.2
Date: Fri, 08 May 2026 01:06:42 +0000
Message-ID: <517880.patch.16f5bc27577b@nixpkgs.nixlore.dev>
In-Reply-To: <517880@nixpkgs.nixlore.dev>
References: <517880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517880/commits/16f5bc27577b94fabbc300900b444f43eff1f5a1
X-GitHub-Login: joshua-morris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/googler/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/go/googler/package.nix

diff --git a/pkgs/by-name/go/googler/package.nix b/pkgs/by-name/go/googler/package.nix
new file mode 100644
index 000000000000..96b277278470
--- /dev/null
+++ b/pkgs/by-name/go/googler/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "googler";
+  version = "4.3.2";
+  pyproject = false;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "jarun";
+    repo = "googler";
+    rev = "v${version}";
+    hash = "sha256-PgWg396AQ15CAnfTXGDpSg1UXx7mNCtknEjJd/KV4MU=";
+  };
+  nativeBuildInputs = [ installShellFiles ];
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 googler $out/bin/googler
+    installManPage googler.1
+    installShellCompletion --bash auto-completion/bash/googler-completion.bash
+    installShellCompletion --name _googler --zsh auto-completion/zsh/_googler
+    installShellCompletion --fish auto-completion/fish/googler.fish
+    runHook postInstall
+  '';
+  meta = {
+    description = "Google Search and Google Site Search from the terminal";
+    homepage = "https://github.com/jarun/googler";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "googler";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
