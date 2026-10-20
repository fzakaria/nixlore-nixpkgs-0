From: "Muddyblack" <70057554+Muddyblack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tidesi-cli: init at 4.0.0
Date: Tue, 20 Oct 2026 11:43:29 +0000
Message-ID: <576364.patch.91096336bb98@nixpkgs.nixlore.dev>
In-Reply-To: <576364@nixpkgs.nixlore.dev>
References: <576364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576364/commits/91096336bb98f6a1f6be0bf7bd8f3aaec1108494
X-GitHub-Login: Muddyblack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ti/tidesi-cli/package.nix | 70 ++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ti/tidesi-cli/package.nix

diff --git a/pkgs/by-name/ti/tidesi-cli/package.nix b/pkgs/by-name/ti/tidesi-cli/package.nix
new file mode 100644
index 000000000000..e771645243de
--- /dev/null
+++ b/pkgs/by-name/ti/tidesi-cli/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  bash,
+  fetchFromGitHub,
+  python3,
+  libsecret,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tidesi-cli";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Muddyblack";
+    repo = "tidesi";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0pKW+8WyGFoSx2MfbS6+0VhfYjm5gUyfRAWYayVpuhk=";
+  };
+
+  # strictDeps: patchShebangs only rewrites `#!/usr/bin/env bash` to an
+  # interpreter that is a runtime input.
+  buildInputs = [ bash ];
+  strictDeps = true;
+  __structuredAttrs = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dest=$out/share/tidesi
+    mkdir -p "$dest" "$out/bin"
+    cp -r backend "$dest/backend"
+    find "$dest" \( -name '__pycache__' -o -name '*.pyc' \) -prune -exec rm -rf {} +
+
+    substituteInPlace "$dest/backend/sh/python-interp.sh" \
+      --replace-fail 'PY_DEFAULT="python3"' \
+                     'PY_DEFAULT="${lib.getExe python3}"'
+    substituteInPlace "$dest/backend/tidesi/providers/antigravity_remote.py" \
+      --replace-fail 'SECRET_TOOL = "secret-tool"' \
+                     'SECRET_TOOL = "${lib.getExe' libsecret "secret-tool"}"'
+
+    # The launchers resolve symlinks to find the tidesi package beside them.
+    ln -s "$dest/backend/sh/tidesi-cli" "$out/bin/tidesi-cli"
+    ln -s "$dest/backend/sh/get-ai-usage" "$out/bin/get-ai-usage"
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/tidesi-cli --help > /dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal frontend of tideSI: provider limits as a table or a status-bar line";
+    homepage = "https://github.com/Muddyblack/tidesi";
+    changelog = "https://github.com/Muddyblack/tidesi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "tidesi-cli";
+    maintainers = [ lib.maintainers.muddyblack ];
+  };
+})
