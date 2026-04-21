From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminalmap: init at 0.1.0
Date: Tue, 21 Apr 2026 22:23:51 +0000
Message-ID: <512215.patch.7b210c5c8c12@nixpkgs.nixlore.dev>
In-Reply-To: <512215@nixpkgs.nixlore.dev>
References: <512215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512215/commits/7b210c5c8c124692c0ca70f9d7a4aa10d09f557d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to render real world maps in your terminal

https://github.com/psmux/TerminalMap
---
 pkgs/by-name/te/terminalmap/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/te/terminalmap/package.nix

diff --git a/pkgs/by-name/te/terminalmap/package.nix b/pkgs/by-name/te/terminalmap/package.nix
new file mode 100644
index 000000000000..e1b8ed3591eb
--- /dev/null
+++ b/pkgs/by-name/te/terminalmap/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "terminalmap";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "psmux";
+    repo = "TerminalMap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6L3K5meR5pR8/U7QbW+qMaO2m+GNVB5Gny5gFCGE+hE=";
+  };
+
+  cargoHash = "sha256-VNvSjxCRO93beSY5DD1Vi/Wz87uYlkyyNeYVf8q860U=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Tool to render real world maps in your terminal";
+    homepage = "https://github.com/psmux/TerminalMap";
+    changelog = "https://github.com/psmux/TerminalMap/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "terminalmap";
+  };
+})
