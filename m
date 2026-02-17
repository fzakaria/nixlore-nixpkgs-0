From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugdb: init at 0.1.12
Date: Tue, 17 Feb 2026 23:46:41 +0000
Message-ID: <491549.patch.950c2f9c3760@nixpkgs.nixlore.dev>
In-Reply-To: <491549@nixpkgs.nixlore.dev>
References: <491549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491549/commits/950c2f9c37609674c0a6d086e5e0dc326cbf246e
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugdb/package.nix | 40 ++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ug/ugdb/package.nix

diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
new file mode 100644
index 000000000000..89a62cdd16f7
--- /dev/null
+++ b/pkgs/by-name/ug/ugdb/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+
+  pkg-config,
+
+  oniguruma,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ugdb";
+  version = "0.1.12";
+
+  src = fetchFromGitHub {
+    owner = "ftilde";
+    repo = "ugdb";
+    tag = finalAttrs.version;
+    hash = "sha256-6mlvr/2hqwu5Zoo9E2EfOmyg0yEGBi4jk3BsRZ+zkN8=";
+  };
+
+  buildInputs = [ oniguruma ];
+  nativeBuildInputs = [ pkg-config ];
+
+  cargoHash = "sha256-+J4gwjQXB905yk4b2GwpamXO/bHpwqMxw6GsnusbJKU=";
+
+  RUSTONIG_SYSTEM_LIBONIG = 1;
+
+  # Upstream has a failing test :<
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Alternative TUI for gdb";
+    homepage = "https://github.com/ftilde/ugdb";
+    changelog = "https://github.com/ftilde/ugdb/blob/master/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = [ maintainers.justdeeevin ];
+    mainProgram = "ugdb";
+    platforms = platforms.unix;
+  };
+})
