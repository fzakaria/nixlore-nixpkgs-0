From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] resolvematrix: init at 1.4.0
Date: Tue, 27 Oct 2026 00:58:36 +0000
Message-ID: <579474.patch.26c31e51c055@nixpkgs.nixlore.dev>
In-Reply-To: <579474@nixpkgs.nixlore.dev>
References: <579474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579474/commits/26c31e51c0558f4ba56a9d4348def27153a5da8b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resolvematrix/package.nix | 42 +++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/re/resolvematrix/package.nix

diff --git a/pkgs/by-name/re/resolvematrix/package.nix b/pkgs/by-name/re/resolvematrix/package.nix
new file mode 100644
index 000000000000..b54e8a1c6b11
--- /dev/null
+++ b/pkgs/by-name/re/resolvematrix/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromForgejo,
+  rustPlatform,
+  aws-lc,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "resolvematrix";
+  version = "1.4.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromForgejo {
+    domain = "forgejo.ellis.link";
+    owner = "continuwuation";
+    repo = "resolvematrix";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Q/qDz50RdwvMBb0tn5sXpeYLNTjGFiQtV1WoDj7n5GI=";
+  };
+
+  buildAndTestSubdir = "cli";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    hash = "sha256-+yvcoVBynJmDcgQCQiCkj9Y1Us0OWvfoMFEdi60tLLs=";
+  };
+
+  meta = {
+    homepage = "https://forgejo.ellis.link/continuwuation/resolvematrix";
+    description = "A tool providing the ability to resolve Matrix server-to-server endpoints from the server name";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ logn ];
+    platforms = lib.platforms.all;
+    mainProgram = "resolvematrix";
+  };
+})
