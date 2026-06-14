From: "zimward" <zimward@zimward.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] run0-sudo-shim: init at 1.3.1
Date: Sun, 14 Jun 2026 17:55:26 +0000
Message-ID: <531733.patch.e8804fa6d305@nixpkgs.nixlore.dev>
In-Reply-To: <531733@nixpkgs.nixlore.dev>
References: <531733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531733/commits/e8804fa6d305bcc13cdaa195716da4198bacd30d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Grimmauld <Grimmauld@grimmauld.de>
(cherry picked from commit f80687b86b737fc18f7260c238626985ba746faa)
---
 pkgs/by-name/ru/run0-sudo-shim/package.nix | 44 ++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ru/run0-sudo-shim/package.nix

diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
new file mode 100644
index 000000000000..fe131cb291b2
--- /dev/null
+++ b/pkgs/by-name/ru/run0-sudo-shim/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  coreutils,
+  polkit-stdin-agent,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "run0-sudo-shim";
+  version = "1.3.1";
+
+  src = fetchFromGitHub {
+    owner = "LordGrimmauld";
+    repo = "run0-sudo-shim";
+    tag = finalAttrs.version;
+    hash = "sha256-QkDoEBgcWh/eKX8jxctMNEy08Sf8kpxXFhWbsygTWz8=";
+  };
+
+  cargoHash = "sha256-ly2e2x1Z1XEXblGqWi+/r5q2FmvpekVfzGVGm+S1xio=";
+
+  __structuredAttrs = true;
+
+  env = {
+    POLKIT_STDIN_AGENT = lib.getExe polkit-stdin-agent;
+    TRUE = lib.getExe' coreutils "true";
+  };
+
+  postInstall = ''
+    ln -s $out/bin/run0-sudo-shim $out/bin/sudo
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Shim for the sudo command that utilizes run0";
+    changelog = "https://github.com/LordGrimmauld/run0-sudo-shim/releases/tag/${finalAttrs.version}";
+    mainProgram = "sudo";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      zimward
+    ];
+  };
+})
