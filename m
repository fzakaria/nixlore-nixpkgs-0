From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clyp: init at 0.9.6
Date: Wed, 11 Feb 2026 05:56:29 +0000
Message-ID: <489329.patch.d28265ec7e60@nixpkgs.nixlore.dev>
In-Reply-To: <489329@nixpkgs.nixlore.dev>
References: <489329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489329/commits/d28265ec7e602001449b3adbd40be2d50135335b
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clyp/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/cl/clyp/package.nix

diff --git a/pkgs/by-name/cl/clyp/package.nix b/pkgs/by-name/cl/clyp/package.nix
new file mode 100644
index 000000000000..227c72be1d0e
--- /dev/null
+++ b/pkgs/by-name/cl/clyp/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  wrapGAppsHook4,
+  gobject-introspection,
+  gtk4,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "clyp";
+  version = "0.9.6";
+
+  src = fetchFromGitHub {
+    owner = "murat-cileli";
+    repo = "clyp";
+    tag = finalAttrs.version;
+    hash = "sha256-7M5LlZKDfY/z8lBfEYeChQprkRRRfOZ3IIn5QuEdQJI=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gobject-introspection
+    gtk4
+  ];
+
+  ldflags = [ "-s" ];
+
+  meta = {
+    description = "Clipboard manager for Linux";
+    homepage = "https://github.com/murat-cileli/clyp";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ paperdigits ];
+    mainProgram = "clyp";
+  };
+})
