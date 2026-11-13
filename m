From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] try-cli: init at 1.10.1
Date: Fri, 13 Nov 2026 11:25:03 +0000
Message-ID: <587618.patch.24861aecb842@nixpkgs.nixlore.dev>
In-Reply-To: <587618@nixpkgs.nixlore.dev>
References: <587618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587618/commits/24861aecb84292948f356ea8328a4c97a69b233e
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manage experiment and worktree directories with fuzzy search.

Assisted-by: Gemini CLI (gemini-3.8-flash)
Assisted-by: Antigravity (Gemini 4 Neon)
---
 pkgs/by-name/tr/try-cli/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/tr/try-cli/package.nix

diff --git a/pkgs/by-name/tr/try-cli/package.nix b/pkgs/by-name/tr/try-cli/package.nix
new file mode 100644
index 000000000000..aa11125021d4
--- /dev/null
+++ b/pkgs/by-name/tr/try-cli/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ruby,
+  bash,
+  makeBinaryWrapper,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "try-cli";
+  version = "1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "try";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZSt6LSp0AQTbdN86lJGJPWcx6oFR63AFi4s8Vjr5a5o=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [
+    ruby
+    bash
+  ];
+
+  postPatch = ''
+    substituteInPlace try.rb \
+      --replace-fail '/usr/bin/env ruby' '${lib.getExe ruby}' \
+      --replace-fail '/usr/bin/env sh' '${lib.getExe' bash "sh"}'
+  '';
+
+  dontBuild = true;
+
+  nativeCheckInputs = [ ruby ];
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    # Detach stdio from the builder PTY (winsize 0x0 breaks TerminalEnvOverrideTest)
+    RUBYOPT="-EUTF-8" rake unit </dev/null 2>&1 | cat
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/try
+    install -Dm755 try.rb $out/share/try/try.rb
+    cp -r lib $out/share/try/lib
+    makeWrapper $out/share/try/try.rb $out/bin/try \
+      --prefix PATH : ${lib.makeBinPath [ ruby ]}
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage experiment and worktree directories with fuzzy search";
+    homepage = "https://github.com/tobi/try";
+    changelog = "https://github.com/tobi/try/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kleinbem ];
+    platforms = lib.platforms.unix;
+    mainProgram = "try";
+  };
+})
