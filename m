From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nono: init at 0.4.1
Date: Fri, 13 Feb 2026 11:19:06 +0000
Message-ID: <490084.patch.7c1b60ffe8ce@nixpkgs.nixlore.dev>
In-Reply-To: <490084@nixpkgs.nixlore.dev>
References: <490084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490084/commits/7c1b60ffe8ce0aa5ffa73aa8c8edcfe01d04724e
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nono/package.nix | 44 ++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/no/nono/package.nix

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
new file mode 100644
index 000000000000..eb95be89a79b
--- /dev/null
+++ b/pkgs/by-name/no/nono/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  pkg-config,
+
+  dbus,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nono";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "always-further";
+    repo = "nono";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-siZK9ELU5RsX2Dc1T8LpOFNVR0Qo3xJ2LfIrqb6abSk=";
+  };
+
+  cargoHash = "sha256-3xuZMXX9YTHY4HsFuOdzbykqOVH/PWuFyLhPbl7baqY=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dbus
+  ];
+
+  meta = {
+    description = "Secure, kernel-enforced sandbox for AI agents, MCP and LLM workloads";
+    homepage = "https://github.com/always-further/nono";
+    changelog = "https://github.com/always-further/nono/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+    mainProgram = "nono";
+    # https://github.com/always-further/nono#platform-support
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
