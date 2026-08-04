From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reka: init at 0-unstable-2026-08-16
Date: Tue, 04 Aug 2026 07:09:28 +0000
Message-ID: <549046.patch.57f7f0f32fb0@nixpkgs.nixlore.dev>
In-Reply-To: <549046@nixpkgs.nixlore.dev>
References: <549046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549046/commits/57f7f0f32fb01d7ac2ca9ccfb09c63a1595624ac
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reka/package.nix | 54 ++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/re/reka/package.nix

diff --git a/pkgs/by-name/re/reka/package.nix b/pkgs/by-name/re/reka/package.nix
new file mode 100644
index 000000000000..aff967643192
--- /dev/null
+++ b/pkgs/by-name/re/reka/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  rustPlatform,
+  fetchgit,
+  pkg-config,
+  libxkbcommon,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "reka";
+  version = "0-unstable-2026-08-16";
+  __structuredAttrs = true;
+
+  src = fetchgit {
+    url = "https://code.tvl.fyi/depot.git:/tools/emacs-pkgs/reka.git";
+    rev = "07de418fedd226b3a807c9ed0fb06eda9f697e0c";
+    hash = "sha256-jdggakCHHRNpRQUjpHHHWyBsU1SL61QIWZMV6A0IWfU=";
+  };
+
+  cargoHash = "sha256-h5FTiU6zR0+w0KVnrjjaeQkSXOuCrQOXbZinJMLrNiY=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libxkbcommon ];
+
+  # Move the module instead of symlinking it, because the fixup phase makes
+  # symlinks relative and emacs.pkgs.withPackages copies them verbatim with
+  # lndir, which leaves a dangling link when the wrapper does not link lib.
+  postInstall = ''
+    install -Dm644 lisp/*.el \
+      --target-directory="$out"/share/emacs/site-lisp
+    mv "$out"/lib/libreka.so "$out"/share/emacs/site-lisp
+    rmdir "$out"/lib
+  '';
+
+  passthru.updateScript = nix-update-script {
+    # The TVL josh proxy cannot be queried for new commits, so use the
+    # official Codeberg mirror, which carries the same commits.
+    extraArgs = [
+      "--version=branch"
+      "--url"
+      "https://codeberg.org/tazjin/reka"
+    ];
+  };
+
+  meta = {
+    description = "Emacs-based window manager for river";
+    homepage = "https://code.tvl.fyi/about/tools/emacs-pkgs/reka";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ yiyu ];
+    platforms = lib.platforms.linux;
+  };
+})
