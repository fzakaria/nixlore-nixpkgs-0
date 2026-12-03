From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z: init at 1.12
Date: Thu, 03 Dec 2026 18:24:15 +0000
Message-ID: <597161.patch.985d8193b45d@nixpkgs.nixlore.dev>
In-Reply-To: <597161@nixpkgs.nixlore.dev>
References: <597161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597161/commits/985d8193b45df2f26ec1a1663ac117c2e9ce65ba
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/z/z/package.nix | 56 ++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/z/z/package.nix

diff --git a/pkgs/by-name/z/z/package.nix b/pkgs/by-name/z/z/package.nix
new file mode 100644
index 000000000000..ac9137063d2e
--- /dev/null
+++ b/pkgs/by-name/z/z/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "z";
+  version = "1.12";
+
+  src = fetchFromGitHub {
+    owner = "rupa";
+    repo = "z";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HpZBhYgaLnF3SNhsx26U0uoXEOkgmw67q6oG1QbHX4E=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 z.sh -t $out/share/z
+    # Allow `. z.sh` without a path: bash and zsh search $PATH when sourcing
+    mkdir -p $out/bin
+    ln -s ../share/z/z.sh $out/bin/z.sh
+    installManPage z.1
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Jump to frequently and recently used directories";
+    longDescription = ''
+      z tracks the directories you use the most and lets you jum to them
+      with partial name. It is a shell script that has to be sourced,
+      for example by adding following to ~/.bashrc or ~/.zshrc:
+
+      . z.sh
+    '';
+    homepage = "https://github.com/rupa/z";
+    license = with lib.licenses; [ wtfpl ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
