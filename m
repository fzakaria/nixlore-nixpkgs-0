From: "Richie Bendall" <richiebendall@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] codex-auth: init at 0.2.8
Date: Thu, 07 May 2026 11:52:11 +0000
Message-ID: <517646.patch.1740f2c84914@nixpkgs.nixlore.dev>
In-Reply-To: <517646@nixpkgs.nixlore.dev>
References: <517646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517646/commits/1740f2c84914cd1b824c39394928a2d5996c98b2
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the codex-auth package.

Pin Zig to zig_0_15 because upstream 0.2.8 fails to build with this checkouts default Zig 0.16.0.

https://github.com/Loongphy/codex-auth/releases/tag/v0.2.8
---
 pkgs/by-name/co/codex-auth/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/co/codex-auth/package.nix

diff --git a/pkgs/by-name/co/codex-auth/package.nix b/pkgs/by-name/co/codex-auth/package.nix
new file mode 100644
index 000000000000..1901f477a279
--- /dev/null
+++ b/pkgs/by-name/co/codex-auth/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  nodejs_24,
+  versionCheckHook,
+  zig_0_15,
+}:
+
+let
+  zig = zig_0_15;
+in
+stdenv.mkDerivation rec {
+  pname = "codex-auth";
+  version = "0.2.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Loongphy";
+    repo = "codex-auth";
+    rev = "v${version}";
+    hash = "sha256-J1aq5ieWkHqze4HF/7Lw+VIa+FxO7vmsXaDJc7VH+Wk=";
+  };
+
+  nativeBuildInputs = [
+    zig
+    makeWrapper
+  ]
+  ++ lib.optional (zig ? hook) zig.hook;
+
+  dontUseZigBuild = true;
+  dontUseZigCheck = true;
+  dontAddPrefix = true;
+
+  zigInstallFlags = [
+    "-Doptimize=ReleaseSafe"
+    "--prefix"
+    (builtins.placeholder "out")
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/codex-auth \
+      --prefix PATH : ${lib.makeBinPath [ nodejs_24 ]}
+  '';
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "CLI for switching and managing Codex accounts";
+    homepage = "https://github.com/Loongphy/codex-auth";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ richienb ];
+    mainProgram = "codex-auth";
+    platforms = lib.platforms.unix;
+  };
+}
