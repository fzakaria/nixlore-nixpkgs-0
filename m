From: "Soispha Peetz" <soispha@b-peetz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unflake: init at 0.2
Date: Tue, 10 Nov 2026 16:12:51 +0000
Message-ID: <586217.patch.d80143e94873@nixpkgs.nixlore.dev>
In-Reply-To: <586217@nixpkgs.nixlore.dev>
References: <586217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586217/commits/d80143e948731b87727975271edad820d7e02fc0
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unflake/package.nix | 46 +++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/un/unflake/package.nix

diff --git a/pkgs/by-name/un/unflake/package.nix b/pkgs/by-name/un/unflake/package.nix
new file mode 100644
index 000000000000..5d543ce9069d
--- /dev/null
+++ b/pkgs/by-name/un/unflake/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  nix-update-script,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "unflake";
+  version = "0.2";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "goldstein";
+    repo = "unflake";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GR41KcXYzcXJQZIhfRgGFCn8SNdMpYDLsquDYgf3vTc=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    mkdir -p $out/bin
+    echo '#!${lib.getExe python3}' > $out/bin/unflake
+    tail -n +2 ./unflake.py >> $out/bin/unflake
+    chmod +x $out/bin/unflake
+
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "An alternative dependency resolver & runtime for Nix flakes";
+    homepage = "https://codeberg.org/goldstein/unflake";
+    changelog = "https://codeberg.org/goldstein/unflake/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      soispha
+      GoldsteinE
+    ];
+    mainProgram = "unflake";
+  };
+})
