From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] riotx: init at 1.15.0
Date: Sun, 07 Jun 2026 21:12:36 +0000
Message-ID: <529257.patch.ecd1fc16d56b@nixpkgs.nixlore.dev>
In-Reply-To: <529257@nixpkgs.nixlore.dev>
References: <529257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529257/commits/ecd1fc16d56b44e6da9e930ef55dc7e5310c1e71
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/riotx/package.nix | 68 +++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ri/riotx/package.nix

diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
new file mode 100644
index 000000000000..9d8a6f8a73b0
--- /dev/null
+++ b/pkgs/by-name/ri/riotx/package.nix
@@ -0,0 +1,68 @@
+{
+  coreutils,
+  fetchzip,
+  findutils,
+  gnused,
+  installShellFiles,
+  jre_headless,
+  lib,
+  makeWrapper,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "riotx";
+  version = "1.15.0";
+
+  src = fetchzip {
+    url = "https://github.com/redis/riotx-dist/releases/download/v${finalAttrs.version}/riotx-${finalAttrs.version}.zip";
+    hash = "sha256-CozuLIkWrRX/b8a+LvEF3r/CwO8JnmLzTsxy5USIU9U=";
+  };
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
+
+  buildInputs = [ jre_headless ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp bin/riotx $out/bin
+    cp -r lib $out
+
+    wrapProgram $out/bin/riotx \
+      --set JAVA_HOME "${jre_headless}" \
+      --set PATH ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnused
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd riotx \
+        --bash <($out/bin/riotx generate-completion bash) \
+        --zsh <($out/bin/riotx generate-completion zsh)
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  meta = {
+    changelog = "https://github.com/redis/riotx-dist/releases/tag/v${finalAttrs.version}";
+    description = "Data integration tool for Redis Cloud and Redis Software";
+    homepage = "https://redis.github.io/riotx";
+    license = lib.licenses.unfree;
+    mainProgram = "riotx";
+    platforms = lib.platforms.unix;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    teams = [ lib.teams.redis ];
+  };
+})
