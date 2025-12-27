From: "Hugo Cartigny (BlueskyFR)" <hugo.cartigny@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bsol-grub2-theme: init at 1.0
Date: Sat, 27 Dec 2025 01:09:25 +0000
Message-ID: <474472.patch.bcb384982a95@nixpkgs.nixlore.dev>
In-Reply-To: <474472@nixpkgs.nixlore.dev>
References: <474472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474472/commits/bcb384982a95d7bb1956ae39393c9a0da999f774
X-GitHub-Login: BlueskyFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsol-grub2-theme/package.nix | 41 ++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/bs/bsol-grub2-theme/package.nix

diff --git a/pkgs/by-name/bs/bsol-grub2-theme/package.nix b/pkgs/by-name/bs/bsol-grub2-theme/package.nix
new file mode 100644
index 000000000000..103d53b2b0ec
--- /dev/null
+++ b/pkgs/by-name/bs/bsol-grub2-theme/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bsol-grub2-theme";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "harishnkr";
+    repo = "bsol";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sUvlue+AXW6VkVYy3WOUuSt548b6LoDpJmQPbgcZDQw=";
+  };
+
+  # Skip build phase
+  dontBuild = true;
+
+  installPhase = ''
+    cp -r bsol/ $out/
+  '';
+
+  # Allow auto-update using `nixpkgs-update` ran by the update bot
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Blue Screen of Death-like theme for Grub";
+    longDescription = ''
+      Installation:
+      ```nix
+      boot.loader.grub.theme = pkgs.bsol-grub2-theme;
+      ```
+    '';
+    homepage = "https://github.com/harishnkr/bsol";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ BlueskyFR ];
+    platforms = lib.platforms.linux;
+  };
+})
