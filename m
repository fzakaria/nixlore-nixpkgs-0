From: "V3RM1N" <mail@v3rm1n.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aniworld-cli: init at 0.1.0
Date: Tue, 05 May 2026 15:49:57 +0000
Message-ID: <516920.patch.90f488babf4c@nixpkgs.nixlore.dev>
In-Reply-To: <516920@nixpkgs.nixlore.dev>
References: <516920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516920/commits/90f488babf4c52991b337f8d54d829242f823035
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/aniworld-cli/package.nix | 53 ++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/an/aniworld-cli/package.nix

diff --git a/pkgs/by-name/an/aniworld-cli/package.nix b/pkgs/by-name/an/aniworld-cli/package.nix
new file mode 100644
index 000000000000..cae67b2408e8
--- /dev/null
+++ b/pkgs/by-name/an/aniworld-cli/package.nix
@@ -0,0 +1,53 @@
+{
+  fetchFromGitHub,
+  makeWrapper,
+  lib,
+  python3,
+  mpv,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "aniworld-cli";
+  version = "0.1.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dxmoc";
+    repo = "aniworld-cli";
+    tag = "v${version}";
+    hash = "sha256-rIMZeomEe/kRvC07tbCX3cKAoIobFZaWgeG4HietlYA=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; [
+    requests
+    beautifulsoup4
+    questionary
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/aniworld-cli \
+      --suffix PATH : ${lib.makeBinPath [ mpv ]}
+  '';
+
+  pythonImportsCheck = [ "aniworld_cli" ];
+
+  meta = {
+    homepage = "https://github.com/dxmoc/aniworld-cli";
+    description = "Pure-Python streaming-only CLI for aniworld.to, playback via mpv";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      v3rm1n0
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "aniworld-cli";
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+    ];
+  };
+}
