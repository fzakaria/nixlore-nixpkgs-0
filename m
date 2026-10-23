From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roughenough: init at 2.2.0
Date: Fri, 23 Oct 2026 10:33:19 +0000
Message-ID: <577752.patch.a4d2c3c8dfed@nixpkgs.nixlore.dev>
In-Reply-To: <577752@nixpkgs.nixlore.dev>
References: <577752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577752/commits/a4d2c3c8dfed0690b6af8c3c12e4840dccbe5d18
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC 10049: https://www.rfc-editor.org/rfc/rfc10049.html
Release: https://github.com/int08h/roughenough/releases/tag/2.2.0
---
 pkgs/by-name/ro/roughenough/package.nix | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ro/roughenough/package.nix

diff --git a/pkgs/by-name/ro/roughenough/package.nix b/pkgs/by-name/ro/roughenough/package.nix
new file mode 100644
index 000000000000..73ee221ada29
--- /dev/null
+++ b/pkgs/by-name/ro/roughenough/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "roughenough";
+  version = "2.2.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "int08h";
+    repo = "roughenough";
+    tag = finalAttrs.version;
+    hash = "sha256-mpCnB0dxb+Jwau28V/pFZ6OuXusNZ6Rvo+4eYpQorwo=";
+  };
+
+  cargoHash = "sha256-DxIHrN8MamZ4zq0/cSC2F64cNGQqRoIMt2jZuImlHa4=";
+
+  postInstall = ''
+    rm $out/bin/roughenough_integration_test $out/bin/roughenough_load_test
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rugged and performant Roughtime (RFC 10049) server and client";
+    homepage = "https://github.com/int08h/roughenough";
+    changelog = "https://github.com/int08h/roughenough/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = [ lib.maintainers.tomfitzhenry ];
+    mainProgram = "roughenough_server";
+  };
+})
