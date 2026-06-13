From: "voidwalter" <voidwalter@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pkgs: add zennotes at v2.3.0
Date: Sat, 13 Jun 2026 09:02:48 +0000
Message-ID: <531293.patch.5363090fa2da@nixpkgs.nixlore.dev>
In-Reply-To: <531293@nixpkgs.nixlore.dev>
References: <531293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531293/commits/5363090fa2dabdebdf2c7f545cdeeee59b02dd2c
X-GitHub-Login: elyrisai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zen-notes/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ze/zen-notes/package.nix

diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
new file mode 100644
index 000000000000..b171af16f492
--- /dev/null
+++ b/pkgs/by-name/ze/zen-notes/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "zennotes";
+  version = "2.3.0";
+
+  src = fetchurl {
+    url = "https://github.com/ZenNotes/zennotes/releases/download/v${version}/ZenNotes-${version}-linux-x86_64.AppImage";
+    hash = "sha256-IvFGK7n3KQVGETmt6hQUy+bZNTOCkfuwH8ifl4KTxxw=";
+  };
+
+  appimage-opts = {
+    inherit pname version src;
+    extraPkgs = pkgs: [
+    ];
+  };
+
+in
+(appimageTools.wrapType2 appimage-opts).overrideAttrs (old: {
+  meta = with lib; {
+    description = "Keyboard-first local Markdown notes with Vim motions, diagrams, and MCP integration";
+    homepage = "https://github.com/ZenNotes/zennotes";
+    license = licenses.mit;
+    maintainers = with maintainers; [ voidwalter ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "zennotes";
+  };
+})
