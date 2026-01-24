From: "MiyakoMeow" <110924386+MiyakoMeow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claude-code-config-switcher: init at 0-unstable-2025-07-15
Date: Sat, 24 Jan 2026 23:32:49 +0000
Message-ID: <483499.patch.71d2ff501b24@nixpkgs.nixlore.dev>
In-Reply-To: <483499@nixpkgs.nixlore.dev>
References: <483499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483499/commits/71d2ff501b24327099ced3bb5a76294951453642
X-GitHub-Login: brightmeows
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../claude-code-config-switcher/package.nix   | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-config-switcher/package.nix

diff --git a/pkgs/by-name/cl/claude-code-config-switcher/package.nix b/pkgs/by-name/cl/claude-code-config-switcher/package.nix
new file mode 100644
index 000000000000..88b5938874e0
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-config-switcher/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  jq,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation {
+  pname = "claude-code-config-switcher";
+  version = "0-unstable-2025-07-15";
+
+  src = fetchFromGitHub {
+    owner = "yoyooyooo";
+    repo = "claude-code-config";
+    rev = "449866d7daae8087abdfb8275eeb1367d8e35d72";
+    hash = "sha256-mVs9IHXl7zYz77Jq3KjNV5/cR7yywiUvMWaORdjZiYI=";
+  };
+
+  propagatedBuildInputs = [ jq ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp ccc $out/bin/claude-code-config-switcher
+    chmod +x $out/bin/claude-code-config-switcher
+
+    # Create symbolic links for convenience
+    ln -s claude-code-config-switcher $out/bin/ccc
+    ln -s claude-code-config-switcher $out/bin/cccs
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+    };
+  };
+
+  meta = {
+    description = "Claude Code configuration switcher - tool for managing different Claude API configurations";
+    homepage = "https://github.com/yoyooyooo/claude-code-config";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MiyakoMeow ];
+    platforms = lib.platforms.unix;
+    mainProgram = "claude-code-config-switcher";
+  };
+}
