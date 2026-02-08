From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commit-notifier: init at 0-unstable-2026-02-07
Date: Sun, 08 Feb 2026 09:39:17 +0000
Message-ID: <488260.patch.5abac96cee2a@nixpkgs.nixlore.dev>
In-Reply-To: <488260@nixpkgs.nixlore.dev>
References: <488260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488260/commits/5abac96cee2a8d7724286114560d8ed758e8d3e2
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit-notifier/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/commit-notifier/package.nix

diff --git a/pkgs/by-name/co/commit-notifier/package.nix b/pkgs/by-name/co/commit-notifier/package.nix
new file mode 100644
index 000000000000..b423da274af8
--- /dev/null
+++ b/pkgs/by-name/co/commit-notifier/package.nix
@@ -0,0 +1,41 @@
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
+  version = "0-unstable-2026-02-07";
+  src = fetchFromGitHub {
+    owner = "linyinfeng";
+    repo = "commit-notifier";
+    rev = "93ad526940c60d3a7be65239e6ff8604ce8c6e17";
+    hash = "sha256-2U1Pp6v68fAxG6pVztHvCGe8FP714o9V2WQFMSmChBQ=";
+  };
+
+  cargoHash = "sha256-IezbCVH3C7i7COZ8Fw7aXym7Q64hy6jxo98aohxgOyA=";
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
+})
