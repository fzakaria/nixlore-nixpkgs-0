From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tesla_auth: init at 0.15.0
Date: Wed, 19 Aug 2026 23:29:47 +0000
Message-ID: <554518.patch.239e2312f55e@nixpkgs.nixlore.dev>
In-Reply-To: <554518@nixpkgs.nixlore.dev>
References: <554518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554518/commits/239e2312f55e5290f0ad03e4d7fce993a1cff7ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3125aa9f72f0bf65cbb2c61d0f0a1809ec43e455)
---
 pkgs/by-name/te/tesla_auth/package.nix | 66 ++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/te/tesla_auth/package.nix

diff --git a/pkgs/by-name/te/tesla_auth/package.nix b/pkgs/by-name/te/tesla_auth/package.nix
new file mode 100644
index 000000000000..71f6d745c842
--- /dev/null
+++ b/pkgs/by-name/te/tesla_auth/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook3,
+  webkitgtk_4_1,
+  xdotool,
+  gtk3,
+  cairo,
+  pango,
+  gdk-pixbuf,
+  glib,
+  libsoup_3,
+  openssl,
+  glib-networking,
+  nss,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tesla_auth";
+  version = "0.15.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "adriankumpf";
+    repo = "tesla_auth";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nidbHxvvvmL0PAh+nNLlYBYM5riGdt4pL4w4UxdEdV0=";
+  };
+
+  cargoHash = "sha256-TkqxzB6ufCFbibVCFM4dI2ZNQpGneNNR7j73YTgI+hE=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    webkitgtk_4_1
+    xdotool
+    gtk3
+    cairo
+    pango
+    gdk-pixbuf
+    glib
+    libsoup_3
+    openssl
+    glib-networking
+    nss
+  ];
+
+  env.STATIC_VCRUNTIME_NO_BUILD = "1";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Securely generate API tokens for third-party access to your Tesla";
+    homepage = "https://github.com/adriankumpf/tesla_auth";
+    license = lib.licenses.mit;
+    mainProgram = "tesla_auth";
+    maintainers = with lib.maintainers; [ brianmay ];
+  };
+})
