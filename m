From: "Yury Shvedov" <yury.shvedov@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxydetox: init at 0.13.0
Date: Wed, 04 Mar 2026 14:13:18 +0000
Message-ID: <496572.patch.47d7772cf170@nixpkgs.nixlore.dev>
In-Reply-To: <496572@nixpkgs.nixlore.dev>
References: <496572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496572/commits/47d7772cf17053a9624ac12474b2d4172e41fe40
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A http proxy which can evaluate PAC files and forward to the correct
parent proxy with authentication

Change-Id: If04bf68d0bdcf9827a376a5c96d48ec99284e108
---
 pkgs/by-name/pr/proxydetox/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/pr/proxydetox/package.nix

diff --git a/pkgs/by-name/pr/proxydetox/package.nix b/pkgs/by-name/pr/proxydetox/package.nix
new file mode 100644
index 000000000000..49a5d1abb4d7
--- /dev/null
+++ b/pkgs/by-name/pr/proxydetox/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+
+  krb5,
+
+  with-negotiate ? true,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "proxydetox";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "kiron1";
+    repo = "proxydetox";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-czc91fIIgMfOY0kjj/gbc1zUD9xjpWMhFDfeWfa7BW4=";
+  };
+  cargoHash = "sha256-nr9+DAa5B35UnkJM3fLnEVGlmhaZSLwP0qjAKP654lY=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    krb5
+  ];
+
+  buildFeatures = lib.optional with-negotiate "negotiate";
+
+  # To build libgssapi-sys
+  env.LD_LIBRARY_PATH = lib.makeLibraryPath finalAttrs.buildInputs;
+
+  meta = {
+    description = "Http proxy with atomatic configuration and authentication";
+    longDescription = ''
+      A http proxy which can evaluate PAC files and forward to the correct
+      parent proxy with authentication.
+    '';
+    homepage = "https://proxydetox.colorto.cc/";
+    downloadPage = "https://github.com/kiron1/proxydetox/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/kiron1/proxydetox/commits/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux; # TODO: This could be used under darwin
+    maintainers = with lib.maintainers; [ maxmosk ];
+    mainProgram = "proxydetox";
+  };
+})
