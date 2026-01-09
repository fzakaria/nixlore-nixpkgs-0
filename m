From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commit-notifier: init at 0-unstable-2026-01-10
Date: Fri, 09 Jan 2026 04:16:52 +0000
Message-ID: <478284.patch.98c7e0fe25ad@nixpkgs.nixlore.dev>
In-Reply-To: <478284@nixpkgs.nixlore.dev>
References: <478284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478284/commits/98c7e0fe25ade56a750bf5654e43da010d039c63
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit-notifier/package.nix | 42 +++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/co/commit-notifier/package.nix

diff --git a/pkgs/by-name/co/commit-notifier/package.nix b/pkgs/by-name/co/commit-notifier/package.nix
new file mode 100644
index 000000000000..0c3abceada58
--- /dev/null
+++ b/pkgs/by-name/co/commit-notifier/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  libgit2,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "commit-notifier";
+  version = "0-unstable-2026-01-10";
+  src = fetchFromGitHub {
+    owner = "linyinfeng";
+    repo = "commit-notifier";
+    rev = "74d95c00f7922aa2032dee0016f3df4dfe2b3637";
+    sha256 = "sha256-WZyWjom12nVYkCb+YrUhrCHLaZGJuOik0yrmreMNGj8=";
+  };
+
+  cargoHash = "sha256-z5t6JpSX7o3VI7DQIO65aBn5QajvtkeyAeWVDIThLh8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    libgit2
+    openssl
+  ];
+
+  meta = {
+    description = "Simple telegram bot monitoring commit status";
+    homepage = "https://github.com/linyinfeng/commit-notifier";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mlyxshi
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "commit-notifier";
+  };
+
+})
