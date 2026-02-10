From: "Nettika" <nettika@leaf.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cavif: init at 1.6.0
Date: Tue, 10 Feb 2026 08:03:17 +0000
Message-ID: <488987.patch.cad2774d1a97@nixpkgs.nixlore.dev>
In-Reply-To: <488987@nixpkgs.nixlore.dev>
References: <488987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488987/commits/cad2774d1a97f24d3bcd5da7ec8a1cad627e4818
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cavif/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ca/cavif/package.nix

diff --git a/pkgs/by-name/ca/cavif/package.nix b/pkgs/by-name/ca/cavif/package.nix
new file mode 100644
index 000000000000..e34ca888f022
--- /dev/null
+++ b/pkgs/by-name/ca/cavif/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  nasm,
+  nix-update-script,
+  nixos-icons,
+  runCommand,
+  testers,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cavif";
+  version = "1.6.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-F2b03x+jklgxa3VcRA3y0wuK7AQ2LJtCEvCa6eFeG3w=";
+  };
+
+  cargoHash = "sha256-x/0Kgf8oWjL6m2/8ol32EJpKkWSgBRbdCTay6KYrtzg=";
+
+  nativeBuildInputs = [ nasm ];
+
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+      encode = runCommand "cavif-encode-test" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
+        cavif ${nixos-icons}/share/icons/hicolor/512x512/apps/nix-snowflake.png -o $out
+      '';
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Encoder/converter CLI for AVIF images";
+    homepage = "https://github.com/kornelski/cavif-rs";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nettika ];
+    mainProgram = "cavif";
+  };
+})
