From: "pagedmov" <kylerclay@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shed: init at 0.45.0
Date: Sun, 23 Aug 2026 09:43:40 +0000
Message-ID: <555699.patch.adda0b14d3e9@nixpkgs.nixlore.dev>
In-Reply-To: <555699@nixpkgs.nixlore.dev>
References: <555699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555699/commits/adda0b14d3e91840440f5e5f10e5644be9439760
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shed/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/sh/shed/package.nix

diff --git a/pkgs/by-name/sh/shed/package.nix b/pkgs/by-name/sh/shed/package.nix
new file mode 100644
index 000000000000..81bb7a8d8e42
--- /dev/null
+++ b/pkgs/by-name/sh/shed/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "shed";
+  version = "0.45.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "km-clay";
+    repo = "shed";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-keZE86qlwexHnw8eKv82E/3spWOJ8ya2zOC+VSidQek=";
+  };
+
+  cargoHash = "sha256-pfiN++c+O+do5DDTV5aH74doNJQ9pn77KJWURCYpgVA=";
+
+  # the test suite has to run single-threaded
+  # or else global state will get clobbered by concurrent threads
+  checkFlags = [ "--test-threads=1" ];
+
+  # install help pages
+  env.SHED_HELP_DIR = "${placeholder "out"}/share/shed/help";
+  postInstall = ''
+    install -Dm644 include/help/* -t $out/share/shed/help
+  '';
+
+  passthru.shellPath = "/bin/shed";
+
+  meta = {
+    description = "POSIX-compatible shell and modal text editor";
+    homepage = "https://github.com/km-clay/shed";
+    changelog = "https://github.com/km-clay/shed/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pagedMov ];
+    mainProgram = "shed";
+    platforms = lib.platforms.linux;
+  };
+})
