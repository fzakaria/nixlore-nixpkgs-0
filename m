From: =?utf-8?b?zrt4Lng=?= <44802527+corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vim-classic: init at 8.3.0
Date: Wed, 10 Jun 2026 09:45:05 +0000
Message-ID: <530282.patch.abd2cfc02214@nixpkgs.nixlore.dev>
In-Reply-To: <530282@nixpkgs.nixlore.dev>
References: <530282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530282/commits/abd2cfc02214207e84d0751f5b7cb8d9cd16fe6f
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vim-classic/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/vi/vim-classic/package.nix

diff --git a/pkgs/by-name/vi/vim-classic/package.nix b/pkgs/by-name/vi/vim-classic/package.nix
new file mode 100644
index 000000000000..817698bbcaf9
--- /dev/null
+++ b/pkgs/by-name/vi/vim-classic/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  ncurses,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vim-classic";
+  version = "8.3.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "vim-classic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-BJuxs7pOMmPVew+W3d/6KFEah6I8TQoRJ4SK8/4daas=";
+  };
+
+  buildInputs = [
+    ncurses
+  ];
+
+  # Same as `vim`: fortified glibc aborts on `:syntax on` ("buffer overflow detected")
+  hardeningDisable =
+    if stdenv.cc.isClang then
+      [
+        "strictflexarrays1"
+      ]
+    else
+      [ "fortify" ];
+
+  enableParallelBuilding = true;
+  # The `install` target races between `strip`ping the installed binary and running it to generate
+  # the help tags: "strip: ...: Text file busy"
+  enableParallelInstalling = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Long-term maintenance fork of Vim 8.2";
+    homepage = "https://vim-classic.org";
+    downloadPage = "https://sr.ht/~sircmpwn/vim-classic/";
+    changelog = "https://git.sr.ht/~sircmpwn/vim-classic/refs/${finalAttrs.src.tag}";
+    license = lib.licenses.vim;
+    maintainers = with lib.maintainers; [ corps-fini ];
+    platforms = lib.platforms.unix;
+    mainProgram = "vim";
+  };
+})
