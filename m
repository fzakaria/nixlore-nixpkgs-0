From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deciduous: init at 0.13.7
Date: Sat, 14 Mar 2026 04:10:20 +0000
Message-ID: <499747.patch.95ebb679b933@nixpkgs.nixlore.dev>
In-Reply-To: <499747@nixpkgs.nixlore.dev>
References: <499747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499747/commits/95ebb679b933a1d7c7a9462f743e657e9928bebc
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deciduous/package.nix | 28 +++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/de/deciduous/package.nix

diff --git a/pkgs/by-name/de/deciduous/package.nix b/pkgs/by-name/de/deciduous/package.nix
new file mode 100644
index 000000000000..49a4519845a3
--- /dev/null
+++ b/pkgs/by-name/de/deciduous/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "deciduous";
+  version = "0.13.7";
+
+  src = fetchCrate {
+    pname = "deciduous";
+    version = finalAttrs.version;
+    hash = "sha256-wx2i8+W55KGviVDvySvm6Eiv9Z83C9EcfmVV5HbTBWk=";
+  };
+
+  cargoHash = "sha256-5iaTC7Zd6L3BMB7McFuxfnPoppwtFYBAJyhMjQd8kGw=";
+
+  meta = {
+    description = "Decision graph tooling for AI-assisted development - track every choice, query your reasoning";
+    mainProgram = "decidous";
+    homepage = "https://notactuallytreyanastasio.github.io/deciduous/";
+    changelog = "https://github.com/notactuallytreyanastasio/deciduous/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers.viraptor ];
+  };
+})
