From: "MathisWellmann" <wellmannmathis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hongdown: init at 0.3.2
Date: Sat, 10 Jan 2026 15:56:46 +0000
Message-ID: <478761.patch.d6964203f5af@nixpkgs.nixlore.dev>
In-Reply-To: <478761@nixpkgs.nixlore.dev>
References: <478761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478761/commits/d6964203f5af38683a1b49247924cc77bb6ab418
X-GitHub-Login: MathisWellmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hongdown` is an opinionated markdown formatter written in rust.
It is useful for maintaining consistent style across a codebase.
---
 pkgs/by-name/ho/hongdown/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/ho/hongdown/package.nix

diff --git a/pkgs/by-name/ho/hongdown/package.nix b/pkgs/by-name/ho/hongdown/package.nix
new file mode 100644
index 000000000000..108aeaf8cd85
--- /dev/null
+++ b/pkgs/by-name/ho/hongdown/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "hongdown";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "dahlia";
+    repo = "hongdown";
+    tag = finalAttrs.version;
+    hash = "sha256-zk5pwiBonI24ZocnpzAbrZ1gfehm+hwjFUeUKcrCnMc=";
+  };
+  cargoHash = "sha256-62cj+gqXgrIqnH82mLFryKgoUJzY3Zw7P/MusYVZiIw=";
+  meta = {
+    description = "Markdown formatter that enforces Hong Minhee's Markdown style conventions";
+    mainProgram = "hongdown";
+    homepage = "https://github.com/dahlia/hongdown";
+    changelog = "https://github.com/dahlia/hongdown/blob/main/CHANGES.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ wellmannmathis ];
+  };
+})
