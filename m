From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtexprintf: init at 1.31
Date: Wed, 27 May 2026 16:08:19 +0000
Message-ID: <524905.patch.3ae7c0ae35d0@nixpkgs.nixlore.dev>
In-Reply-To: <524905@nixpkgs.nixlore.dev>
References: <524905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524905/commits/3ae7c0ae35d03064a422fa8d80bcfafa80685f20
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtexprintf/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/libtexprintf/package.nix

diff --git a/pkgs/by-name/li/libtexprintf/package.nix b/pkgs/by-name/li/libtexprintf/package.nix
new file mode 100644
index 000000000000..b77c26960544
--- /dev/null
+++ b/pkgs/by-name/li/libtexprintf/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libtexprintf";
+  version = "1.31";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "bartp5";
+    repo = "libtexprintf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OXDcohfSfik0H1MpoznN267OVTYkW75N+TIF6lRRvZ0=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Library providing printf-style formatted output routines with tex-like syntax support";
+    homepage = "https://github.com/bartp5/libtexprintf";
+    changelog = "https://github.com/bartp5/libtexprintf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ambossmann ];
+    mainProgram = "libtexprintf";
+    platforms = lib.platforms.all;
+  };
+})
