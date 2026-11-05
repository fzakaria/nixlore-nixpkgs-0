From: "7nzzbzn5dt-art" <314653343+7nzzbzn5dt-art@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] galmuri: init at 2.40.4
Date: Thu, 05 Nov 2026 05:19:02 +0000
Message-ID: <583472.patch.5aab875c5e2a@nixpkgs.nixlore.dev>
In-Reply-To: <583472@nixpkgs.nixlore.dev>
References: <583472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583472/commits/5aab875c5e2a9a0c60e88c03d8622ab57a3ed288
X-GitHub-Login: 7nzzbzn5dt-art
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/ga/galmuri/package.nix | 42 +++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/ga/galmuri/package.nix

diff --git a/pkgs/by-name/ga/galmuri/package.nix b/pkgs/by-name/ga/galmuri/package.nix
new file mode 100644
index 000000000000..b3b10760ab3b
--- /dev/null
+++ b/pkgs/by-name/ga/galmuri/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "galmuri";
+  version = "2.40.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchzip {
+    url = "https://github.com/quiple/galmuri/releases/download/v${finalAttrs.version}/Galmuri-v${finalAttrs.version}.zip";
+    stripRoot = false;
+    hash = "sha256-RNM+YeGDZJn4gyYY7KMmQUoUJRf+FCttqgqiwlt8e1U=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 *.ttf -t $out/share/fonts/truetype
+    install -Dm444 *.bdf -t $out/share/fonts/misc
+    install -Dm444 *.woff2 -t $out/share/fonts/woff2
+    install -Dm444 LICENSE.txt -t $out/share/doc/galmuri
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Pixel fonts inspired by the Nintendo DS";
+    homepage = "https://galmuri.quiple.dev/";
+    changelog = "https://github.com/quiple/galmuri/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.ofl;
+    maintainers = [ lib.maintainers._7nzzbzn5dt-art ];
+    platforms = lib.platforms.all;
+  };
+})
