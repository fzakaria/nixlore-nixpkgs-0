From: "LuoChen" <luochen1990@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-webui: init at 0.1.56
Date: Thu, 13 Nov 2025 08:45:48 +0000
Message-ID: <461181.patch.1f179a16bb7d@nixpkgs.nixlore.dev>
In-Reply-To: <461181@nixpkgs.nixlore.dev>
References: <461181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461181/commits/1f179a16bb7d9cbf28b0b84406214d07e9455520
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/claude-code-webui/package.nix | 134 ++++++++++++++++++
 1 file changed, 134 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-webui/package.nix

diff --git a/pkgs/by-name/cl/claude-code-webui/package.nix b/pkgs/by-name/cl/claude-code-webui/package.nix
new file mode 100644
index 000000000000..42e331228690
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-webui/package.nix
@@ -0,0 +1,134 @@
+{
+  lib,
+  claude-code,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_latest,
+  deno,
+  python3,
+  git,
+}:
+
+let
+  version = "0.1.56";
+  nodejs = nodejs_latest;
+
+  frontend = buildNpmPackage rec {
+    pname = "claude-code-webui-frontend";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "sugyan";
+      repo = "claude-code-webui";
+      rev = version;
+      hash = "sha256-KFGLk9GH3IlmwC1eBNtfpEJ6plX7NtxuxTXuj1lwlos=";
+    };
+
+    sourceRoot = "source/frontend";
+
+    inherit nodejs;
+
+    npmDepsHash = "sha256-FCeGRQbgwFJQZ+Z/Gwz2abjYKxrpPva8fde69fu26C4=";
+
+    buildPhase = ''
+      runHook preBuild
+      npm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out
+      cp -r dist $out/
+      runHook postInstall
+    '';
+  };
+
+in
+buildNpmPackage rec {
+  pname = "claude-code-webui";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "sugyan";
+    repo = "claude-code-webui";
+    rev = version;
+    hash = "sha256-KFGLk9GH3IlmwC1eBNtfpEJ6plX7NtxuxTXuj1lwlos=";
+  };
+
+  sourceRoot = "source/backend";
+
+  inherit nodejs;
+
+  npmDepsHash = "sha256-ql2kuseCT/i54qWxIB7HXm19u1VUtqdhOftvyr46up4=";
+
+  preBuild = ''
+    # Set HOME for Deno (not needed for npm build)
+    export HOME=$TMPDIR
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    # Generate version
+    node scripts/generate-version.js
+
+    # Build clean and bundle
+    npm run build:clean
+    npm run build:bundle
+
+    # Copy frontend files manually to avoid the script's path expectations
+    mkdir -p dist/static
+    cp -r ${frontend}/dist/* dist/static/
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin $out/lib
+
+    # Copy the built backend dist and node_modules
+    cp -r dist $out/lib/
+    cp -r node_modules $out/lib/
+
+    # Create the main executable
+    cat > $out/bin/claude-code-webui <<EOF
+    #!${nodejs}/bin/node
+    const path = require('path');
+    const fs = require('fs');
+
+    const mainScript = path.join('$out', 'lib', 'dist', 'cli', 'node.js');
+
+    if (fs.existsSync(mainScript)) {
+      require(mainScript);
+    } else {
+      console.error('claude-code-webui main script not found at:', mainScript);
+      process.exit(1);
+    }
+    EOF
+
+    chmod +x $out/bin/claude-code-webui
+    runHook postInstall
+  '';
+
+  # Runtime dependencies
+  nativeBuildInputs = [
+    deno
+    python3
+    git
+  ];
+
+  # This package depends on claude-code at runtime
+  passthru.dependencies = [ claude-code ];
+
+  meta = with lib; {
+    description = "Web-based interface for the Claude Code CLI with streaming chat interface";
+    homepage = "https://github.com/sugyan/claude-code-webui";
+    changelog = "https://github.com/sugyan/claude-code-webui/blob/main/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ luochen1990 ];
+    mainProgram = "claude-code-webui";
+    platforms = platforms.unix;
+  };
+}
