From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpg-tui: migrate to by-name
Date: Mon, 23 Mar 2026 13:37:06 +0000
Message-ID: <502645.patch.b1e33c00b6a0@nixpkgs.nixlore.dev>
In-Reply-To: <502645@nixpkgs.nixlore.dev>
References: <502645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502645/commits/b1e33c00b6a0c3bc813b3bc7f985e7c061b972ae
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpg-tui/package.nix     | 61 +++++++++++++++++++++++++
 pkgs/tools/security/gpg-tui/default.nix | 61 -------------------------
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 61 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpg-tui/package.nix
 delete mode 100644 pkgs/tools/security/gpg-tui/default.nix

diff --git a/pkgs/by-name/gp/gpg-tui/package.nix b/pkgs/by-name/gp/gpg-tui/package.nix
new file mode 100644
index 000000000000..d222798cc1f4
--- /dev/null
+++ b/pkgs/by-name/gp/gpg-tui/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  gpgme,
+  libgpg-error,
+  pkg-config,
+  python3,
+  libiconv,
+  darwin,
+  x11Support ? true,
+  libxcb,
+  libxkbcommon,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "gpg-tui";
+  version = "0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "orhun";
+    repo = "gpg-tui";
+    rev = "v${version}";
+    hash = "sha256-qGm0eHpVFGn8tNdEnmQ4oIfjCxyixMFYdxih7pHvGH0=";
+  };
+
+  cargoHash = "sha256-XdT/6N7CJJ8LY0KmkO6PuRdnq1FZvbZrGhky1hmyr2Y=";
+
+  nativeBuildInputs = [
+    gpgme # for gpgme-config
+    libgpg-error # for gpg-error-config
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    gpgme
+    libgpg-error
+  ]
+  ++ lib.optionals x11Support [
+    libxcb
+    libxkbcommon
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+    darwin.libresolv
+  ];
+
+  meta = {
+    description = "Terminal user interface for GnuPG";
+    homepage = "https://github.com/orhun/gpg-tui";
+    changelog = "https://github.com/orhun/gpg-tui/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      dotlambda
+      matthiasbeyer
+    ];
+    mainProgram = "gpg-tui";
+  };
+}
diff --git a/pkgs/tools/security/gpg-tui/default.nix b/pkgs/tools/security/gpg-tui/default.nix
deleted file mode 100644
index 0d974a230347..000000000000
--- a/pkgs/tools/security/gpg-tui/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  gpgme,
-  libgpg-error,
-  pkg-config,
-  python3,
-  libiconv,
-  libresolv,
-  x11Support ? true,
-  libxcb,
-  libxkbcommon,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gpg-tui";
-  version = "0.11.1";
-
-  src = fetchFromGitHub {
-    owner = "orhun";
-    repo = "gpg-tui";
-    rev = "v${version}";
-    hash = "sha256-qGm0eHpVFGn8tNdEnmQ4oIfjCxyixMFYdxih7pHvGH0=";
-  };
-
-  cargoHash = "sha256-XdT/6N7CJJ8LY0KmkO6PuRdnq1FZvbZrGhky1hmyr2Y=";
-
-  nativeBuildInputs = [
-    gpgme # for gpgme-config
-    libgpg-error # for gpg-error-config
-    pkg-config
-    python3
-  ];
-
-  buildInputs = [
-    gpgme
-    libgpg-error
-  ]
-  ++ lib.optionals x11Support [
-    libxcb
-    libxkbcommon
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-    libresolv
-  ];
-
-  meta = {
-    description = "Terminal user interface for GnuPG";
-    homepage = "https://github.com/orhun/gpg-tui";
-    changelog = "https://github.com/orhun/gpg-tui/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      dotlambda
-      matthiasbeyer
-    ];
-    mainProgram = "gpg-tui";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ca745747ca7..05a0c0cb9642 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1788,10 +1788,6 @@ with pkgs;
 
   ghidra-bin = callPackage ../tools/security/ghidra { };
 
-  gpg-tui = callPackage ../tools/security/gpg-tui {
-    inherit (darwin) libresolv;
-  };
-
   hocr-tools = with python3Packages; toPythonApplication hocr-tools;
 
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
