From: "fe2-Nyxar" <153492661+fe2-Nyxar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Create package.nix
Date: Thu, 25 Sep 2025 04:25:29 +0000
Message-ID: <445942.patch.db10d6c508f0@nixpkgs.nixlore.dev>
In-Reply-To: <445942@nixpkgs.nixlore.dev>
References: <445942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445942/commits/db10d6c508f0a5c22d3d7c9a536b66927aa5c8d8
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

base24 schemes
---
 pkgs/by-name/ba/base24-schemes/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ba/base24-schemes/package.nix

diff --git a/pkgs/by-name/ba/base24-schemes/package.nix b/pkgs/by-name/ba/base24-schemes/package.nix
new file mode 100644
index 000000000000..ec5db63f625d
--- /dev/null
+++ b/pkgs/by-name/ba/base24-schemes/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "base24-schemes";
+  version = "unstable-2025-9-25";
+
+  src = fetchFromGitHub {
+    owner = "tinted-theming";
+    repo = "schemes";
+    rev = "317a5e10c35825a6c905d912e480dfe8e71c7559";
+    hash = "sha256-d4km8W7w2zCUEmPAPUoLk1NlYrGODuVa3P7St+UrqkM=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/themes/
+    install base24/*.yaml $out/share/themes/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "All the color schemes for use in base24 packages";
+    homepage = "https://github.com/tinted-theming/schemes";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [fe2-Nyxar];
+  };
+})
