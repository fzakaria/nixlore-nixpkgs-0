From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdesk: init at 1.3
Date: Mon, 30 Nov 2026 14:22:07 +0000
Message-ID: <595582.patch.493e4c902c96@nixpkgs.nixlore.dev>
In-Reply-To: <595582@nixpkgs.nixlore.dev>
References: <595582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595582/commits/493e4c902c969f54f82aba0f759029cf87a8087e
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdesk/package.nix | 36 +++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/vd/vdesk/package.nix

diff --git a/pkgs/by-name/vd/vdesk/package.nix b/pkgs/by-name/vd/vdesk/package.nix
new file mode 100644
index 000000000000..3558c1b31f34
--- /dev/null
+++ b/pkgs/by-name/vd/vdesk/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libx11,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vdesk";
+  version = "1.3";
+
+  src = fetchurl {
+    url = "https://offog.org/files/vdesk-${finalAttrs.version}.tar.gz";
+    hash = "sha256-vWaZEhHCytAX4f939M2jUrRQ1SxCBuPIjjgAK/mB9fE=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  buildInputs = [ libx11 ];
+
+  enableParallelBuilding = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Virtual desktops for any window manager";
+    homepage = "https://offog.org/code/vdesk/";
+    mainProgram = "vdesk";
+    license = with lib.licenses; [ free ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ castorNova2 ];
+  };
+})
