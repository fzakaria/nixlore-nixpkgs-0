From: "HizKz" <hizume0308@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex-history: init at 0.5.0
Date: Thu, 06 Aug 2026 13:50:19 +0000
Message-ID: <549884.patch.43eb8bde6f9f@nixpkgs.nixlore.dev>
In-Reply-To: <549884@nixpkgs.nixlore.dev>
References: <549884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549884/commits/43eb8bde6f9ff7e3036ce2fd27086ef85f4125f3
X-GitHub-Login: HizKz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/co/codex-history/package.nix | 52 +++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-history/package.nix

diff --git a/pkgs/by-name/co/codex-history/package.nix b/pkgs/by-name/co/codex-history/package.nix
new file mode 100644
index 000000000000..444583762626
--- /dev/null
+++ b/pkgs/by-name/co/codex-history/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGoModule,
+  codex,
+  fetchFromGitHub,
+  makeWrapper,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "codex-history";
+  version = "0.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "HizKz";
+    repo = "codex-history";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0cm/tCg2Na6ojNIXupmHKTkkyFqtFNWVTORnbFe0bno=";
+  };
+
+  vendorHash = "sha256-eA9P3TJHxwmfgmeqpj0SufJx/p2Bt+gAC0+Q/TwSetE=";
+
+  subPackages = [ "cmd/codex-history" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/HizKz/codex-history/internal/buildinfo.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/codex-history \
+      --prefix PATH : ${lib.makeBinPath [ codex ]}
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  meta = {
+    description = "Browse, search, and resume local Codex conversations";
+    homepage = "https://github.com/HizKz/codex-history";
+    changelog = "https://github.com/HizKz/codex-history/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ HizKz ];
+    mainProgram = "codex-history";
+    platforms = lib.platforms.unix;
+  };
+})
