From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-sbom: init at 0.10.0
Date: Fri, 12 Sep 2025 08:06:26 +0000
Message-ID: <442296.patch.2fae19ae3d97@nixpkgs.nixlore.dev>
In-Reply-To: <442296@nixpkgs.nixlore.dev>
References: <442296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442296/commits/2fae19ae3d9787f24797577259cf07c04e9a1599
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-sbom/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ca/cargo-sbom/package.nix

diff --git a/pkgs/by-name/ca/cargo-sbom/package.nix b/pkgs/by-name/ca/cargo-sbom/package.nix
new file mode 100644
index 000000000000..3b3485635bce
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-sbom/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-sbom";
+  version = "0.10.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-2/5FCK5CCDVPemsALm6OSTfiCHGwxxp9o2R9kZ+WKP8=";
+  };
+
+  cargoHash = "sha256-99C9wFnQwQmJax89EjMU3E6xIh1eGiFiX1lF7HPdLQw=";
+
+  doCheck = true;
+
+  meta = {
+    description = "Create software bill of materials (SBOM) for Rust";
+    mainProgram = "cargo-sbom";
+    homepage = "https://github.com/psastras/sbom-rs";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [
+      shimun
+    ];
+  };
+}
