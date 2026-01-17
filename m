From: "conao3" <conao3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vibe-kanban: init at 0.0.155
Date: Sat, 17 Jan 2026 14:55:24 +0000
Message-ID: <481048.patch.82d5bd975ed1@nixpkgs.nixlore.dev>
In-Reply-To: <481048@nixpkgs.nixlore.dev>
References: <481048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481048/commits/82d5bd975ed195510888887754c729e5e1938dc8
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vibe-kanban/package.nix | 68 +++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/vi/vibe-kanban/package.nix

diff --git a/pkgs/by-name/vi/vibe-kanban/package.nix b/pkgs/by-name/vi/vibe-kanban/package.nix
new file mode 100644
index 000000000000..e633c49b259f
--- /dev/null
+++ b/pkgs/by-name/vi/vibe-kanban/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  nodejs,
+  pnpm,
+  fetchPnpmDeps,
+  pnpmConfigHook,
+  makeWrapper,
+  pkg-config,
+  sqlite,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "vibe-kanban";
+  version = "0.0.155";
+
+  src = fetchFromGitHub {
+    owner = "BloopAI";
+    repo = "vibe-kanban";
+    tag = "v${version}-20260117094247";
+    hash = "sha256-5t/mEeeddqygOT7+s+FZ2R08gKsrcbYoxv/1G9bC/XE=";
+  };
+
+  cargoHash = "sha256-RmIjC+URRPnOFncWVTp0nmSf+lfhsQ9dz/4AGeujAnQ=";
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit pname version src;
+    hash = "sha256-dbOKNE4Q1Z4VjbbrNoShi+/8FdGg4r4a12GkEEH7URw=";
+    fetcherVersion = 3;
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm
+    pnpmConfigHook
+    makeWrapper
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
+  doCheck = false;
+
+  preBuild = ''
+    pushd frontend
+    pnpm build
+    popd
+  '';
+
+  postInstall = ''
+    mv $out/bin/server $out/bin/vibe-kanban
+    wrapProgram $out/bin/vibe-kanban
+  '';
+
+  meta = {
+    description = "Get 10X more out of Claude Code, Gemini CLI, Codex, Amp and other coding agents";
+    homepage = "https://vibekanban.com";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ conao3 ];
+    mainProgram = "vibe-kanban";
+    platforms = lib.platforms.unix;
+  };
+}
