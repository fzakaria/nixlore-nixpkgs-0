From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cupp: init at 0-unstable-2026-07-17
Date: Sun, 18 Jan 2026 22:42:21 +0000
Message-ID: <481453.patch.4d8da53c9272@nixpkgs.nixlore.dev>
In-Reply-To: <481453@nixpkgs.nixlore.dev>
References: <481453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481453/commits/4d8da53c927291c0af34f89653e384032fa14067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cupp/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cu/cupp/package.nix

diff --git a/pkgs/by-name/cu/cupp/package.nix b/pkgs/by-name/cu/cupp/package.nix
new file mode 100644
index 000000000000..676bfdbd74c7
--- /dev/null
+++ b/pkgs/by-name/cu/cupp/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  lib,
+  ncurses,
+  nix-update-script,
+  python3,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cupp";
+  version = "0-unstable-2026-07-17";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mebus";
+    repo = "cupp";
+    rev = "b77f1ae66c10ab2d0fa09c67017949fb5ba187aa";
+    hash = "sha256-eNE8DUFtFFEfBsm3TrL3GcnBXPQ7x0kfzZHH49Jqy5w=";
+  };
+
+  buildInputs = [ python3 ];
+
+  postPatch = ''
+    substituteInPlace cupp.py \
+      --replace-fail 'os.system("clear")' 'os.system("${lib.getExe' ncurses "clear"}")'
+  '';
+
+  # cupp.py looks up cupp.cfg next to its resolved path
+  installPhase = ''
+    runHook preInstall
+
+    install -D cupp.py --target-directory=$out/share/cupp
+    install -Dm644 cupp.cfg --target-directory=$out/share/cupp
+    mkdir -p $out/bin
+    ln -s ../share/cupp/cupp.py $out/bin/${finalAttrs.meta.mainProgram}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Common User Passwords Profiler";
+    homepage = "https://github.com/mebus/cupp";
+    changelog = "https://github.com/mebus/cupp/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    mainProgram = "cupp";
+    platforms = lib.platforms.all;
+  };
+})
