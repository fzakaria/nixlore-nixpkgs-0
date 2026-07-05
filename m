From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure-mcp-light: init at 0.2.2
Date: Sun, 05 Jul 2026 16:06:36 +0000
Message-ID: <538716.patch.df148ba41f26@nixpkgs.nixlore.dev>
In-Reply-To: <538716@nixpkgs.nixlore.dev>
References: <538716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538716/commits/df148ba41f2663b4e1f942e6891666a4adc7bb5f
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure-mcp-light/package.nix | 76 +++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/cl/clojure-mcp-light/package.nix

diff --git a/pkgs/by-name/cl/clojure-mcp-light/package.nix b/pkgs/by-name/cl/clojure-mcp-light/package.nix
new file mode 100644
index 000000000000..04df61ffad55
--- /dev/null
+++ b/pkgs/by-name/cl/clojure-mcp-light/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  babashka,
+  runtimeShell,
+  parinfer-rust,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "clojure-mcp-light";
+  version = "0.2.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "bhauman";
+    repo = "clojure-mcp-light";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PzYQ6WBlApjGbiAy+FS7QC+Mriqr9Jq6d5cr0LZ2Unk=";
+  };
+
+  buildInputs = [
+    babashka
+    parinfer-rust
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase =
+    let
+      scripts = [
+        {
+          name = "clj-nrepl-eval";
+          module = "clojure-mcp-light.nrepl-eval";
+        }
+        {
+          name = "clj-paren-repair";
+          module = "clojure-mcp-light.paren-repair";
+        }
+        {
+          name = "clj-paren-repair-claude-hook";
+          module = "clojure-mcp-light.hook";
+        }
+      ];
+      mkScript = { name, module }: ''
+        cat > $out/bin/${name} <<SCRIPT
+        #!${runtimeShell}
+        export PATH="${parinfer-rust}/bin:\$PATH"
+        exec ${babashka}/bin/bb --config $src/bb.edn --deps-root $src -m ${module} -- "\$@"
+        SCRIPT
+
+        chmod +x $out/bin/${name}
+      '';
+    in
+    ''
+      runHook preInstall
+      mkdir -p $out/bin
+      ${lib.concatMapStrings mkScript scripts}
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple Clojure tooling for AI coding assistants";
+    homepage = "https://github.com/bhauman/clojure-mcp-light";
+    changelog = "https://github.com/bhauman/clojure-mcp-light/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+    mainProgram = "clojure-mcp-light";
+    platforms = lib.platforms.all;
+  };
+})
