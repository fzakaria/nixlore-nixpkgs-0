From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] golazo: init at 0.21.0
Date: Sun, 12 Apr 2026 17:28:14 +0000
Message-ID: <509319.patch.869d9367eed3@nixpkgs.nixlore.dev>
In-Reply-To: <509319@nixpkgs.nixlore.dev>
References: <509319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509319/commits/869d9367eed38f19049b94f07ff8e61169dce349
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b67983b12c810e3943c679c6b83883cfdb6c8366)
---
 pkgs/by-name/go/golazo/package.nix | 42 ++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/go/golazo/package.nix

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
new file mode 100644
index 000000000000..c3fbb1916487
--- /dev/null
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  gitUpdater,
+  libnotify,
+}:
+buildGoModule (finalAttrs: {
+  pname = "golazo";
+  version = "0.21.0";
+
+  src = fetchFromGitHub {
+    owner = "0xjuanma";
+    repo = "golazo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TWpaW8MTkYEOp+7dd3LiDs05tCB3riUPmFRzhMiAeZI=";
+  };
+
+  vendorHash = "sha256-M2gfqU5rOfuiVSZnH/Dr8OVmDhyU2jYkgW7RuIUTd+E=";
+
+  subPackages = [ "." ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libnotify ];
+
+  ldflags = [
+    "-X github.com/0xjuanma/golazo/cmd.Version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Minimal TUI app to keep up with live & recent football/soccer matches written in Go";
+    homepage = "https://github.com/0xjuanma/golazo";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    mainProgram = "golazo";
+    maintainers = with lib.maintainers; [ rafaelrc ];
+  };
+})
